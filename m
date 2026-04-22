From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] minc_tools: migrate to by-name
Date: Wed, 22 Apr 2026 20:57:23 +0000
Message-ID: <512527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512527
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `minc-tools` by moving its Nix expression to a new location and updating its dependencies and build process for better compatibility and maintainability. The changes include improvements to how Perl dependencies are handled, as well as several important patches to the build scripts to resolve compatibility issues with newer toolchains.

Key changes:

**Refactoring and Dependency Management:**
* Moved the `minc-tools` package definition from `pkgs/applications/science/biology/minc-tools/default.nix` to `pkgs/by-name/mi/minc_tools/package.nix`, and updated dependency handling to use `perlPackages` for `perl` and `TextFormat` instead of referencing them directly.

**Build and Compatibility Fixes:**
* Added patches in the `postPatch` phase to:
  - Rename the colliding `NAN` token to `MINC_NAN` in Flex/Bison parser files to avoid macro conflicts.
  - Rename the `fdiv` function to `minc_fdiv` in `mincblob.c` to prevent conflicts with glibc 2.42's `<math.h>`.
  - Remove legacy unprototyped C declarations in `ecat_write.c` to fix build failures under GCC 15 strictness.

**Top-level Package List Cleanup:**
* Removed the old reference to `minc_tools` from `pkgs/top-level/all-packages.nix`, reflecting the migration to the new package location and dependency style.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/512527
base-commit: a6da441378ee71319f397f01023d29bae77ecb51
