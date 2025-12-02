From: "jul-sh" <jul-sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fontspector: init at 1.5.1-git
Date: Tue, 02 Dec 2025 23:30:37 +0000
Message-ID: <467304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467304
X-GitHub-Login: jul-sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

This PR adds [fontspector](https://github.com/fonttools/fontspector), a modern font quality assurance tool built on the Rust-based skrifa library. Fontspector is the successor to fontbakery and performs comprehensive checks on font files to ensure they meet quality standards and specifications, particularly for Google Fonts.

## Changes

- Added `fontspector` package to `pkgs/by-name/fo/fontspector/`
- Includes patches to support offline builds in Nix's sandboxed environment

## Implementation details

The package includes a patch (`fontspector-offline.patch`) and vendored files that make the build work in Nix's sandboxed environment. The original build script downloads OpenType script and language tag definitions from Microsoft's documentation at build time, which doesn't work in sandboxed builds. The vendored files were generated from the original build script and contain the necessary OpenType definitions.

## Testing

- Built successfully with `nix-build -A fontspector`
- Verified the binary executes correctly

## Maintainership

Looking for a maintainer to be added to the package.

---

**Metadata:**
- Package: fontspector
- Version: 1.5.1-git  
- License: Apache-2.0
- Homepage: https://github.com/fonttools/fontspector

---
GitHub: https://github.com/NixOS/nixpkgs/pull/467304
base-commit: 54f0fc143ce19da5d57eeb71f7d7134405202f0c
