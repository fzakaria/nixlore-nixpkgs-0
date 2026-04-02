From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] engauge-digitizer: migrate to by-name, refactor
Date: Thu, 02 Apr 2026 17:54:07 +0000
Message-ID: <506071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506071
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `engauge-digitizer` to modernize its Nix packaging and improve maintainability. The package definition is moved to the `by-name` directory and updated to consistently use `libsForQt5` for all Qt5 dependencies, aligning with current best practices.

**Refactoring and Modernization:**

* Moved and renamed the package definition from `pkgs/applications/science/math/engauge-digitizer/default.nix` to `pkgs/by-name/en/engauge-digitizer/package.nix` for better organization and discoverability.
* Updated the package to use `libsForQt5` for all Qt5-related dependencies (`qtbase`, `qttools`, `poppler`, `qmake`, `wrapQtAppsHook`), ensuring consistency and compatibility with other Qt5 packages.
* Adjusted environment variables to reference Qt5 libraries from `libsForQt5`, fixing include and library paths for `poppler` and `openjpeg`.
* Refactored the derivation to use the new function argument style (`stdenv.mkDerivation (finalAttrs: { ... })`).

**Package Set Integration:**

* Removed the legacy `engauge-digitizer` entry from `all-packages.nix`, as the package is now provided via the `by-name` directory.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/506071
base-commit: 5c6966bdd57fe30e8d7c9db0290543700969bcff
