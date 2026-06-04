@echo off
REM ============================================================
REM   Abre la copia local de Revival Agency en el navegador
REM   levantando un pequeno servidor web local (recomendado).
REM ============================================================
cd /d "%~dp0"
echo Iniciando servidor local de Revival Agency...
start "RevivalServer" /min cmd /c "C:\Python314\python.exe -m http.server 8099 --directory revivalagency.es"
timeout /t 1 >nul
start "" http://localhost:8099/
echo.
echo  Web abierta en:  http://localhost:8099/
echo.
echo  Para APAGAR el servidor, cierra la ventana minimizada
echo  llamada "RevivalServer" (o pulsa una tecla aqui y se cerrara todo).
echo.
pause >nul
taskkill /FI "WINDOWTITLE eq RevivalServer*" /F >nul 2>&1
