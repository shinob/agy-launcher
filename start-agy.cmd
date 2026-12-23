@echo off
setlocal DisableDelayedExpansion
set "TARGET_DIR=%~dp0"

rem Use Windows Terminal when available (except UNC paths)
if "%TARGET_DIR:~0,2%"=="\\" goto :legacy
where wt.exe >nul 2>&1
if errorlevel 1 goto :legacy

rem Append dot so a trailing backslash does not escape the closing quote
if "%TARGET_DIR:~-1%"=="\" set "TARGET_DIR=%TARGET_DIR%."
start "" wt.exe -d "%TARGET_DIR%" powershell.exe -NoLogo -NoExit -Command "agy"
endlocal
exit /b 0

:legacy
pushd "%TARGET_DIR%"
if errorlevel 1 goto :cd_error
powershell.exe -NoLogo -NoExit -Command "agy"
popd
endlocal
exit /b 0

:cd_error
echo Failed to change directory to "%TARGET_DIR%"
pause
endlocal
exit /b 1
