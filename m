From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] various: migrate qt6 packages to by-name
Date: Sun, 26 Apr 2026 23:51:14 +0000
Message-ID: <513819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513819
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the Bitcoin package definition in Nixpkgs to use `qt6Packages` for its Qt dependencies, updates how hooks are imported for Darwin builds, and moves the package to a new location under `pkgs/by-name/bi/bitcoin`. It also removes the direct definition of the `bitcoin` package from `all-packages.nix`, relying instead on the new package structure. The most important changes are:

**Migration to `qt6Packages` and Qt6 support:**
* Replaces previous `qtbase` and `qttools` dependencies with `qt6Packages.qtbase` and `qt6Packages.qttools`, and updates `wrapQtAppsHook` to use `qt6Packages.wrapQtAppsHook` for improved Qt6 support.

**Refactoring Darwin hooks:**
* Imports `autoSignDarwinBinariesHook` from the `darwin` package set, and updates its usage to be consistent with other Darwin-specific hooks.

**Zeromq build customization:**
* Customizes the `zeromq` dependency by overriding it to disable `Curve`, `Drafts`, and `libsodium` features for Bitcoin builds.

**Package location and structure changes:**
* Moves the Bitcoin package definition from `pkgs/applications/blockchains/bitcoin/default.nix` to `pkgs/by-name/bi/bitcoin/package.nix` for better organization.

**Top-level package definition cleanup:**
* Removes the direct definition of the `bitcoin` package from `pkgs/top-level/all-packages.nix`, as it is now provided via the new package structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/513819
base-commit: 2756942c0dd9caf6e52aef90d73e9f19b23d39fa
