# Claude File Organizer
$downloadsPath = "C:\Users\82103\Downloads"

$rules = @{
    "Images"     = @("*.jpg","*.jpeg","*.png","*.gif","*.bmp","*.webp","*.svg","*.ico")
    "Videos"     = @("*.mp4","*.mkv","*.avi","*.mov","*.wmv","*.flv","*.webm")
    "Documents"  = @("*.pdf","*.docx","*.doc","*.xlsx","*.xls","*.pptx","*.ppt","*.txt","*.hwp")
    "Archives"   = @("*.zip","*.rar","*.7z","*.tar","*.gz")
    "Code"       = @("*.js","*.ts","*.py","*.java","*.html","*.css","*.json","*.xml","*.sh","*.bat")
    "Installers" = @("*.exe","*.msi","*.dmg","*.pkg")
    "Audio"      = @("*.mp3","*.wav","*.flac","*.aac","*.ogg","*.m4a")
}

foreach ($folder in $rules.Keys) {
    $targetPath = Join-Path $downloadsPath $folder
    if (-not (Test-Path $targetPath)) {
        New-Item -ItemType Directory -Path $targetPath | Out-Null
    }
    foreach ($ext in $rules[$folder]) {
        Get-ChildItem -Path $downloadsPath -Filter $ext -File |
            Move-Item -Destination $targetPath -ErrorAction SilentlyContinue
    }
}

Write-Host "[JARVIS] Download folder organized!" -ForegroundColor Cyan