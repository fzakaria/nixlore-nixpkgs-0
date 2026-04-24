From: "XanderTheDev" <XanderTheDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brother-mfc6490cw: add printer driver
Date: Fri, 24 Apr 2026 01:04:31 +0000
Message-ID: <512956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512956
X-GitHub-Login: XanderTheDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Brother MFC-6490CW printer driver (LPR + CUPS wrapper) to nixpkgs.

This package is based on the official Brother i386 Debian drivers and is adapted for NixOS by:
- unpacking the upstream .deb packages
- patching hardcoded filesystem paths to the Nix store
- wrapping binaries with required runtime dependencies
- fixing paper defaults to A4 instead of Letter

The driver installs:
- LPR filter (brmfc6490cw filter)
- CUPS wrapper
- PPD file for CUPS configuration

Tested on x86_64-linux:
- printer is detected by CUPS
- printing works successfully

Upstream download:
https://support.brother.com/g/b/downloadtop.aspx?c=us&lang=en&prod=mfc6490cw_all

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512956
base-commit: 8ed5b172d322934dc514507b7c9ab3ad16c4a6d7
