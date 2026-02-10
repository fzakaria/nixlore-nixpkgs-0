From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xygrib: migrate to by-name
Date: Tue, 10 Feb 2026 23:11:47 +0000
Message-ID: <489241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489241
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and updates the packaging for `xygrib`, a weather application, in the Nixpkgs repository. The package definition has been moved and updated to use the `libsForQt5` set for its Qt dependencies, improving maintainability and compatibility with Qt5. The most important changes are grouped below:

**Package location and referencing:**
* Renamed and moved the package file from `pkgs/applications/misc/xygrib/default.nix` to `pkgs/by-name/xy/xygrib/package.nix`, aligning with the by-name directory convention.

**Qt dependency management:**
* Updated all Qt dependencies to use `libsForQt5` (e.g., `libsForQt5.qtbase`, `libsForQt5.qttools`, `libsForQt5.wrapQtAppsHook`), replacing direct references to `qtbase`, `qttools`, and `wrapQtAppsHook`. This ensures consistent Qt5 usage and easier upgrades

**Nixpkgs packaging improvements:**
* Changed the `sha256` attribute to `hash` in the `fetchFromGitHub` call, following modern Nixpkgs conventions.
* Removed the explicit `xygrib` definition from `pkgs/top-level/all-packages.nix`, as the new packaging approach leverages `libsForQt5.callPackage` and the by-name structure for improved package referencing.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/489241
base-commit: f11dc2d43659607806a6f1d002b36df10658a20c
