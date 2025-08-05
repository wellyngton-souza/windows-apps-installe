# Verifica se o Winget está instalado
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Write-Host "ERRO: Winget não encontrado. Instale-o via Microsoft Store." -ForegroundColor Red
    exit 1
}

# Solicita elevação (administrador) se necessário
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Start-Process pwsh.exe "-NoProfile -ExecutionPolicy Bypass -File `"$($MyInvocation.MyCommand.Path)`"" -Verb RunAs
    exit
}

# Lista de programas para instalar (ID do Winget)
$apps = @(
    "OBSProject.OBSStudio",
    "Mozilla.Firefox",
    "ShareX.ShareX",
    "Git.Git",
    "Microsoft.VisualStudioCode",
    "Insomnia.Insomnia",
    "Valve.Steam",
    "Oracle.MySQL",
    "Python.Python.3.13"
)

Write-Host "=== INSTALADOR DE PROGRAMAS (WINGET) ===" -ForegroundColor Magenta
Write-Host "Os seguintes apps serão instalados:" -ForegroundColor Cyan
$apps | ForEach-Object { Write-Host "- $_" }

# Confirmação do usuário
$confirma = Read-Host "Continuar? (S/N)"
if ($confirma -ne "S" -and $confirma -ne "s") {
    Write-Host "Cancelado pelo usuário." -ForegroundColor Yellow
    exit
}

# Instala cada app da lista
foreach ($app in $apps) {
    Write-Host "`nInstalando $app..." -ForegroundColor Cyan
    winget install --id $app -e --accept-package-agreements --accept-source-agreements
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ $app instalado com sucesso!" -ForegroundColor Green
    } else {
        Write-Host "X Falha ao instalar $app (Código: $LASTEXITCODE)" -ForegroundColor Red
    }
}

# Mensagem final
Write-Host "`n=== PROCESSO CONCLUÍDO! ===" -ForegroundColor Magenta
pause