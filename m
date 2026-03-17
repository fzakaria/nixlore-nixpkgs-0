From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pipelight: migrate to by-name, modernize derivation
Date: Tue, 17 Mar 2026 15:27:04 +0000
Message-ID: <500753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500753
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `pipelight` to improve maintainability and consistency with Nixpkgs conventions. The package is moved to the `pkgs/by-name` directory, updated to use the new callPackage argument style, and its dependencies are cleaned up to better support 32-bit builds.

**Packaging and directory structure updates:**
- Moved the `pipelight` package from `pkgs/tools/misc/pipelight/default.nix` to `pkgs/by-name/pi/pipelight/package.nix`, aligning with the by-name directory structure.

**Build system and dependency improvements:**
- Changed from using `stdenv` to `stdenv_32bit` (now referenced as `stdenv_32bit` and assigned to `stdenv'`) to ensure proper 32-bit environment for building `pipelight`.
- Updated dependency handling: now takes `pkgsi686Linux` as an argument and uses `pkgsi686Linux.wine-staging` for the `wine_custom` variable, ensuring the correct 32-bit Wine is used.
- Refactored the derivation to use the new `mkDerivation (finalAttrs: { ... })` style instead of `rec { ... }`, and replaced references to `version` with `finalAttrs.version` for consistency.

**Top-level package set cleanup:**
- Removed the old `pipelight` entry from `all-packages.nix`, as the package is now auto-discovered in the new directory structure.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500753
base-commit: 784d11dcb7ac8c3b9b2b936ca4a01c7d78193bdf
