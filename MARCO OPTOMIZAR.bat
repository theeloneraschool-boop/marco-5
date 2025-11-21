@echo off
title SIGMA MARCO - FPS FIX
color 07
mode con: cols=60 lines=20

:menu
cls
echo.
echo ------------------------------------------------------------
echo              SIGMA MARCO SYSTEM TOOL
echo              ( DEV BY SIGMA MARCO )
echo ------------------------------------------------------------
echo.
echo   1) FIXED DROP FPS
echo   2) CLEAN AND BOOST  (Safe Junk Cleaner)
echo   3) ADVANCED BOOST MODE (Deep Optimisation)
echo   4) GAME BOOST MODE (Close Browsers)
echo   5) EXIT
echo   6) RESOLUTION FIX (Display Reset)
echo.
set /p opt=Select Option: 

if %opt%==1 goto fps
if %opt%==2 goto clean
if %opt%==3 goto deep
if %opt%==4 goto game
if %opt%==5 exit
if %opt%==6 goto resol
goto menu

:fps
cls
echo Fixing FPS Drops...
ipconfig /flushdns >nul
netsh int ip reset >nul
netsh winsock reset >nul
echo Done!
pause
goto menu

:clean
cls
echo Cleaning Junk...
del /f /q %temp%\* >nul 2>&1
del /f /q C:\Windows\Temp\* >nul 2>&1
echo Cleaned Successfully!
pause
goto menu

:deep
cls
echo Applying Deep Optimisation...
sc stop "SysMain" >nul 2>&1
sc config "SysMain" start=disabled >nul 2>&1
echo Boost Complete!
pause
goto menu

:game
cls
echo Closing Background Apps...
taskkill /f /im chrome.exe >nul 2>&1
taskkill /f /im msedge.exe >nul 2>&1
taskkill /f /im discord.exe >nul 2>&1
echo Game Mode Activated!
pause
goto menu

:resol
cls
echo Applying Resolution Fix...
echo.

echo >>nul

echo - Resetting display outputs...
DisplaySwitch.exe /internal

echo - Re-applying GPU config...
rundll32.exe display.dll,ShowAdapterSettings 0

echo - Resetting Display Scaling...
reg add "HKCU\Control Panel\Desktop" /v LogPixels /t REG_DWORD /d 96 /f >nul 2>&1

echo - Forcing graphics reload...
taskkill /f /im explorer.exe >nul 2>&1
start explorer.exe

echo Resolution Fix Applied!
pause
goto menu
