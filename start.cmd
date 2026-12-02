@echo off
cd /d "%~dp0"

if not exist .venv (
    echo [*] Создание виртуального окружения...
    python -m venv .venv
)

echo [*] Активация окружения...
call .venv\Scripts\activate

echo [*] Установка зависимостей...
python -m pip install --upgrade pip
pip install -r requirements.txt

echo [*] Запуск приложения...
python main.py

pause
