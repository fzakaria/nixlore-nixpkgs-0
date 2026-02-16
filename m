From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencode: add update.sh script
Date: Mon, 16 Feb 2026 14:40:25 +0000
Message-ID: <491061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491061
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

This pull request adds an `update.sh` script for the opencode package that automates the update process for maintainers.

## Changes

- Added `pkgs/by-name/op/opencode/update.sh`: A shell script that automates package updates by:
  - Fetching the latest release version from GitHub
  - Computing the new source hash
  - Building node_modules and capturing the output hash
  - Updating both the version and hashes in `package.nix`

## Benefits

- Maintainers can now run a single command to update the package
- The script handles hash computation for all platforms automatically
- Reduces manual work and potential for errors in hash updates
- Follows the pattern used by other packages in nixpkgs
- Much faster than `nix-shell maintainers/scripts/update.nix`

## Testing

The script has been tested and successfully:
- Fetches the latest version from GitHub
- Computes source hash correctly
- Builds node_modules and extracts the correct hash
- Updates both darwin and linux hashes in a single run
- Detects when already on the latest version and exits gracefully

## Checklist

- [x] Tested the script locally
- [x] Following Nixpkgs contributing guidelines
- [x] Package builds successfully
- [x] Code follows style conventions

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491061
base-commit: f59140cb02b8b71ecae10cfba26e1e4af83f1516
