From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] dvtm{,-unstable}: inline derivation and modernize packaging, migrate to by-name
Date: Sun, 23 Aug 2026 15:36:03 +0000
Message-ID: <555779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555779
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `dvtm` and `dvtm-unstable` by migrating their definitions to the `pkgs/by-name` directory and updating their packaging logic. It also removes the old package definitions and updates the top-level package list to use the new locations.

**Migration to pkgs/by-name:**

* Added new package definitions for `dvtm` and `dvtm-unstable` in `pkgs/by-name/dv/dvtm/package.nix` and `pkgs/by-name/dv/dvtm-unstable/package.nix`, using updated fetchers and patch handling, and supporting custom configuration via `customConfig`. [[1]](diffhunk://#diff-f1077ab8cfe02cb7fafc102ed82d069e551f3c25737a53ef0a0b406fc41de393R1-R67) [[2]](diffhunk://#diff-ce06e477f39cdabe8a7b0e252ea0ed7043191da1a732035cdaeee99038e0507fR1-R72)

**Cleanup of old packaging:**

* Removed the old `dvtm` packaging files: `pkgs/tools/misc/dvtm/default.nix`, `pkgs/tools/misc/dvtm/dvtm.nix`, and `pkgs/tools/misc/dvtm/unstable.nix`. [[1]](diffhunk://#diff-004775a5ff1d253409d106a3a17474a033d254c505e203996f0e1275a68c6855L1-L19) [[2]](diffhunk://#diff-015e367061cd205230a3527afede8523f70e928be00595c69c1c08f1e2839189L1-L50) [[3]](diffhunk://#diff-18c44f91c09645bfaff5414d3e6fa1db044f3833e2ce6d22226ad716713206daL1-L31)

**Top-level package updates:**

* Updated `pkgs/top-level/all-packages.nix` to reference the new `dvtm` and `dvtm-unstable` packages from their new locations, removing the old references.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555779
base-commit: ba9d909a0693fdf5ac67accae726f4044a513a76
