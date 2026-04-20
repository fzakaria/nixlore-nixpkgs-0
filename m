From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wpa_supplicant{,_gui}: migrate to by-name, refactor
Date: Mon, 20 Apr 2026 17:57:41 +0000
Message-ID: <511813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511813
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and updates the packaging of `wpa_supplicant` and its GUI in the Nixpkgs repository. The main changes involve moving the package definitions to a new directory, updating dependencies to use `libsForQt5`, and modernizing the derivation syntax.

**Package reorganization and modernization:**

* Moved `wpa_supplicant` and `wpa_supplicant_gui` package definitions from `pkgs/os-specific/linux/` to `pkgs/by-name/wp/`, and updated references accordingly.

* Updated `wpa_supplicant` to use the `stdenv.mkDerivation (finalAttrs: { ... })` syntax and replaced references to `version` with `finalAttrs.version` for improved consistency and maintainability.

**Dependency updates for GUI:**

* Changed `wpa_supplicant_gui` to use `libsForQt5` for `qtbase`, `qmake`, and `wrapQtAppsHook` dependencies, ensuring compatibility with the current Qt packaging approach.

**Cleanup:**

* Removed legacy references to old package paths from `all-packages.nix`, reflecting the migration to the new directory structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/511813
base-commit: d1889b0b33862cd066019cf78420cfceefe2bae8
