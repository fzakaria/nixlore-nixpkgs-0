From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] clementine: migrate to by-name, remove old protobuf
Date: Sat, 11 Apr 2026 22:41:06 +0000
Message-ID: <509109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509109
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `clementine` by moving its definition to the `pkgs/by-name` directory, updating its dependencies to use `libsForQt5`, and cleaning up redundant or outdated dependency specifications. The changes improve maintainability and consistency with modern Nixpkgs practices.

**Refactoring and Dependency Updates:**

* Moved the `clementine` package definition from `pkgs/applications/audio/clementine/default.nix` to `pkgs/by-name/cl/clementine/package.nix` for better organization.
* Updated most Qt and related dependencies to use the `libsForQt5` attribute set (e.g., `libsForQt5.qtbase`, `libsForQt5.qjson`), replacing direct references and simplifying dependency management.

* Removed redundant or unnecessary dependencies such as `qjson`, `qtbase`, `qtx11extras`, `qttools`, and `qca-qt5` from the main input lists, relying instead on `libsForQt5`.

**Build and Plugin Handling:**

* Moved the definition of `gst_plugins` into the package file and removed its override from `all-packages.nix`, centralizing plugin management.

* Switched to using `libsForQt5.wrapQtAppsHook` in `nativeBuildInputs` for improved Qt application wrapping.

**Top-level Package Cleanup:**

* Removed the custom `clementine` override from `pkgs/top-level/all-packages.nix`, as configuration is now handled in the package file.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/509109
base-commit: 24c75e99f2a1196dac0902151fee42cabe9a930d
