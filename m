From: "ltpie123" <ltpie123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] ipfs-desktop: init at 0.46.0
Date: Tue, 21 Oct 2025 05:50:10 +0000
Message-ID: <454096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454096
X-GitHub-Login: ltpie123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add IPFS Desktop, a desktop application for IPFS that allows users to run an IPFS node and access the distributed web.

## Changes

- **New package**: `ipfs-desktop` at version 0.46.0
- **Pre-built binaries**: Uses official GitHub releases for reliability
- **Desktop integration**: Proper .desktop file with `makeDesktopItem`
- **Wrapper script**: Handles library paths for Electron applications
- **Icon support**: Copies application icon to pixmaps directory

## Technical Details

- Uses `fetchurl` to download pre-built Linux binaries
- Implements proper FHS structure with app files in `/lib/ipfs-desktop/`
- Creates wrapper script in `/bin/ipfs-desktop` pointing to real executable
- Uses `makeDesktopItem` for desktop integration (follows nixpkgs conventions)
- Handles icon installation with fallback warnings

## Testing

- ✅ Builds successfully without network issues
- ✅ All dependencies properly linked via autoPatchelf
- ✅ Desktop integration works correctly
- ✅ No file duplication (efficient package structure)
- ✅ Follows nixpkgs attribute ordering conventions

## Maintainer

- @ltpie123 

This package follows all nixpkgs conventions and is ready for inclusion.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/454096
base-commit: 88fc36fa5d4c5bcbdd9e6576b9e326e3ca9cb6bd
