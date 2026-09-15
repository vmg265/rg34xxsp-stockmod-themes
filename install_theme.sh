#!/bin/sh
# Theme Installer Script
# Reference: https://github.com/vmg265/anbernic-stockmod-themes/

echo "Starting theme installation..."

# Get the directory where the script is located, so it can be run from anywhere
SCRIPT_DIR="$(dirname "$0")"

# Merge and replace folders into /mnt/vendor
for folder in bin res1 res2 res3 res4; do
    if [ -d "$SCRIPT_DIR/$folder" ]; then
        echo "Installing $folder..."
        # Using cp -rf to forcefully merge directories and replace files
        cp -rf "$SCRIPT_DIR/$folder" /mnt/vendor/
    fi
done

# Ensure all files are written to the disk
sync

echo "Theme installed successfully!"
echo "Exiting in 3 seconds..."
sleep 3
