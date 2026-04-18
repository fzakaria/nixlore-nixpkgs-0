From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] caffe: migrate to by-name, modernize
Date: Sat, 18 Apr 2026 16:07:23 +0000
Message-ID: <511179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511179
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the Caffe package definition in Nixpkgs, moving it to the new package directory structure and improving its configuration flexibility. The most important changes are summarized below:

**Refactoring and Relocation:**
* Moved the Caffe package from `pkgs/applications/science/math/caffe/default.nix` to `pkgs/by-name/ca/caffe/package.nix` to align with the new package organization.

**Configuration and Dependency Improvements:**
* Updated the package to use `openblas` instead of the generic `blas` and made `opencv4` default to `opencv4WithoutCuda`, with the option to override

* Made support for LMDB, LevelDB, and Python configurable via the `config.caffe` attribute set, allowing for more flexible package customization.

**Nix Expression Modernization:**
* Refactored the derivation to use the `finalAttrs` argument style and updated `fetchFromGitHub` to use `tag` and `hash` instead of `rev` and `sha256`.
* Updated the function ending to use the new style, closing with `})` instead of `}`.

**Top-level Package List Cleanup:**
* Removed the old Caffe package entry from `pkgs/top-level/all-packages.nix` as part of the migration to the new structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/511179
base-commit: aebdf13a3a1290370158b60ff01276c2b7e83ccc
