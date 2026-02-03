Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$greenNeon = "#00FF41"
$darkBg = "#050505"
$blueSky = "#00BFFF"
$purpleFN = "#A020F0"

# --- VENTANA PRINCIPAL ---
$form = New-Object System.Windows.Forms.Form
$form.Text = "GABOYUTU ULTIMATE DECRYPTOR v6.0 - ALL-IN-ONE EDITION"
$form.Size = New-Object System.Drawing.Size(1250, 850)
$form.StartPosition = "CenterScreen"
$form.BackColor = $darkBg
$form.ForeColor = "White"
$form.Font = New-Object System.Drawing.Font("Consolas", 9)

# --- CABECERA ---
$title = New-Object System.Windows.Forms.Label
$title.Text = ">> GABOYUTU_MEGA_SUITE_STABLE_VERSION_V6_LOADED..."
$title.Font = New-Object System.Drawing.Font("Consolas", 14, [System.Drawing.FontStyle]::Bold)
$title.ForeColor = $greenNeon
$title.AutoSize = $true
$title.Location = New-Object System.Drawing.Point(20, 10)
$form.Controls.Add($title)

$tweaks = @{}

# Funcion universal para crear opciones
function Add-Option($parent, $txt, $id, $y, $color = "White") {
    $cb = New-Object System.Windows.Forms.CheckBox
    $cb.Text = $txt
    $cb.AutoSize = $true
    $cb.Location = New-Object System.Drawing.Point(15, $y)
    $cb.ForeColor = $color
    $parent.Controls.Add($cb)
    $tweaks[$id] = $cb
}

# --- GRUPO 1: ESSENTIAL ---
$gp1 = New-Object System.Windows.Forms.GroupBox
$gp1.Text = " ESSENTIAL TWEAKS " ; $gp1.ForeColor = $blueSky
$gp1.Size = New-Object System.Drawing.Size(280, 580) ; $gp1.Location = New-Object System.Drawing.Point(20, 50)
$form.Controls.Add($gp1)

Add-Option $gp1 "Create Restore Point" "Restore" 40
Add-Option $gp1 "Delete Temp Files" "Temps" 70
Add-Option $gp1 "Disable Telemetry" "Tele" 100
Add-Option $gp1 "Disable GameDVR" "GDVR" 130
Add-Option $gp1 "Disable Hibernation" "Hiber" 160
Add-Option $gp1 "Run Disk Cleanup" "Cleanup" 190
Add-Option $gp1 "Set Services to Manual" "ServMan" 220
Add-Option $gp1 "Disable Location" "Loc" 250

# --- GRUPO 2: ADVANCED & NETWORK ---
$gp2 = New-Object System.Windows.Forms.GroupBox
$gp2.Text = " ADVANCED / NET " ; $gp2.ForeColor = "Red"
$gp2.Size = New-Object System.Drawing.Size(280, 580) ; $gp2.Location = New-Object System.Drawing.Point(320, 50)
$form.Controls.Add($gp2)

Add-Option $gp2 "Disable IPv6" "IPv6" 40
Add-Option $gp2 "Prefer IPv4 over IPv6" "IPv4" 70
Add-Option $gp2 "Disable Background Apps" "BackApps" 100
Add-Option $gp2 "Disable Microsoft Copilot" "Copilot" 130
Add-Option $gp2 "Optimize NTFS" "NTFS" 160
Add-Option $gp2 "Remove MS Edge" "Edge" 190
Add-Option $gp2 "Power Throttling Off" "PwrThr" 220

# --- GRUPO 3: PREFERENCES ---
$gp3 = New-Object System.Windows.Forms.GroupBox
$gp3.Text = " PREFERENCES / UI " ; $gp3.ForeColor = "White"
$gp3.Size = New-Object System.Drawing.Size(280, 580) ; $gp3.Location = New-Object System.Drawing.Point(620, 50)
$form.Controls.Add($gp3)

Add-Option $gp3 "Dark Theme Windows" "Dark" 40
Add-Option $gp3 "Show File Extensions" "Ext" 70
Add-Option $gp3 "Show Hidden Files" "Hidden" 100
Add-Option $gp3 "Disable Mouse Accel" "Mouse" 130
Add-Option $gp3 "Classic Context Menu" "Classic" 160
Add-Option $gp3 "Disable Bing Start" "Bing" 190
Add-Option $gp3 "Ultimate Perf Plan" "MaxPerf" 220

# --- GRUPO 4: FORTNITE PROTOCOL ---
$gp4 = New-Object System.Windows.Forms.GroupBox
$gp4.Text = " FORTNITE PROTOCOL " ; $gp4.ForeColor = $purpleFN
$gp4.Size = New-Object System.Drawing.Size(280, 580) ; $gp4.Location = New-Object System.Drawing.Point(920, 50)
$form.Controls.Add($gp4)

Add-Option $gp4 "High CPU Priority (FN)" "FN_Pri" 40
Add-Option $gp4 "Lower Net Latency (Ping)" "FN_Ping" 70
Add-Option $gp4 "Clear Shader Cache" "FN_Shad" 100
Add-Option $gp4 "Optimize EAC AntiCheat" "FN_EAC" 130
Add-Option $gp4 "Disable Multimedia Sch" "FN_MMS" 160
Add-Option $gp4 "Input Lag Reduction" "FN_Lag" 190

# --- MOTOR DE EJECUCION ---
$action = {
    Write-Host "INICIANDO SECUENCIA GABOYUTU..." -ForegroundColor Cyan

    # Lógica General
    if ($tweaks["Restore"].Checked) { Checkpoint-Computer -Description "GaboyutuG" -RestorePointType "MODIFY_SETTINGS" }
    if ($tweaks["MaxPerf"].Checked) { powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 }
    if ($tweaks["Classic"].Checked) { reg add "HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32" /ve /d "" /f }
    if ($tweaks["Tele"].Checked) { Set-ItemProperty -Path "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DataCollection" -Name "AllowTelemetry" -Value 0 }

    # Lógica Fortnite
    if ($tweaks["FN_Pri"].Checked) {
        $path = "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\FortniteClient-Win64-Shipping.exe\PerfOptions"
        if (!(Test-Path $path)) { New-Item -Path $path -Force }
        Set-ItemProperty -Path $path -Name "CpuPriorityClass" -Value 3
    }
    
    if ($tweaks["FN_Ping"].Checked) {
        $interfaces = "HKLM:\System\CurrentControlSet\Services\Tcpip\Parameters\Interfaces"
        Get-ChildItem $interfaces | ForEach-Object {
            Set-ItemProperty -Path $_.PSPath -Name "TcpAckFrequency" -Value 1 -ErrorAction SilentlyContinue
            Set-ItemProperty -Path $_.PSPath -Name "TCPNoDelay" -Value 1 -ErrorAction SilentlyContinue
        }
    }

    if ($tweaks["FN_Lag"].Checked) {
        Set-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" -Name "SystemResponsiveness" -Value 0
    }

    [System.Windows.Forms.MessageBox]::Show("PROTOCOLOS COMPLETADOS. REINICIA PARA APLICAR.", "GABOYUTU SYSTEM")
}

# --- BOTONES FINALES ---
$btnRun = New-Object System.Windows.Forms.Button
$btnRun.Text = ">>> EJECUTAR TODOS LOS TWEAKS <<<"
$btnRun.Size = New-Object System.Drawing.Size(580, 60)
$btnRun.Location = New-Object System.Drawing.Point(20, 680)
$btnRun.FlatStyle = "Flat" ; $btnRun.FlatAppearance.BorderColor = $greenNeon
$btnRun.ForeColor = $greenNeon ; $btnRun.Font = New-Object System.Drawing.Font("Consolas", 12, [System.Drawing.FontStyle]::Bold)
$btnRun.Add_Click($action)
$form.Controls.Add($btnRun)

$btnYT = New-Object System.Windows.Forms.Button
$btnYT.Text = "CANAL DE YOUTUBE"
$btnYT.Size = New-Object System.Drawing.Size(580, 60)
$btnYT.Location = New-Object System.Drawing.Point(620, 680)
$btnYT.FlatStyle = "Flat" ; $btnYT.FlatAppearance.BorderColor = "Red"
$btnYT.ForeColor = "Red" ; $btnYT.Font = New-Object System.Drawing.Font("Consolas", 12, [System.Drawing.FontStyle]::Bold)
$btnYT.Add_Click({ Start-Process "https://www.youtube.com/@G4boyutu" })
$form.Controls.Add($btnYT)

$form.ShowDialog()