From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] {riseup,calyx}-vpn: migrate to by-name
Date: Tue, 24 Mar 2026 14:29:08 +0000
Message-ID: <503064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503064
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the Bitmask VPN application in Nixpkgs. The main goal is to modularize the package, support multiple providers (Riseup and Calyx), and update the build to use Qt6 consistently. The changes improve maintainability and make it easier to add or update VPN providers in the future.

**Provider modularization and package split:**
- The Bitmask VPN package is now parameterized by provider, with new separate packages for `riseup-vpn` and `calyx-vpn` that override the provider argument. This replaces the previous hardcoded provider logic and removes direct references from `all-packages.nix`.

**Migration to Qt6:**
- All Qt5 dependencies and hooks have been replaced with their Qt6 equivalents by using `qt6Packages`, ensuring consistent use of Qt6 throughout the build and patching process

**Provider-specific branding and installation:**
- Executable names, desktop files, and icons are now provider-specific (e.g., `riseup-vpn`, `calyx-vpn`) instead of using a generic name, improving clarity in the desktop environment and menus.

**Minor technical improvements:**
- Updated the fetcher attribute from `sha256` to `hash` for consistency with modern Nixpkgs conventions.
- Adjusted patching and build steps to use the correct Qt6 tools and paths.

**File and directory reorganization:**
- The Bitmask VPN package file has been moved and renamed from `pkgs/tools/networking/bitmask-vpn/default.nix` to `pkgs/by-name/bi/bitmask-vpn/package.nix` as part of ongoing package set restructuring.

## Things done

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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503064
base-commit: dfcb1b736e248bec8a5d64b775d65b8a617cfd87
