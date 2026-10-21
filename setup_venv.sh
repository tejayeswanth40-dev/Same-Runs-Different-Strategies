
#!/usr/bin/env bash
set -e

# Always run from the directory containing this script.
cd "$(dirname "$0")"

echo "Checking Python installation..."

if command -v python3 >/dev/null 2>&1; then
    PYTHON=python3
elif command -v python >/dev/null 2>&1; then
    PYTHON=python
else
    echo "Error: Python is not installed."
    exit 1
fi

echo "Using: $($PYTHON --version)"

if [ ! -d ".venv" ]; then
    echo "Creating virtual environment..."
    "$PYTHON" -m venv .venv
else
    echo "Virtual environment already exists."
fi

echo "Upgrading pip..."
.venv/bin/python -m pip install --upgrade pip

if [ -f "requirements.txt" ]; then
    echo "Installing project dependencies..."
    .venv/bin/python -m pip install -r requirements.txt
else
    echo "No requirements.txt found; installing analysis packages..."
    .venv/bin/python -m pip install \
        pandas numpy matplotlib seaborn jupyter ipykernel
fi

echo ""
echo "Setup complete!"
echo "Activate the environment with:"
echo "  source .venv/bin/activate"
