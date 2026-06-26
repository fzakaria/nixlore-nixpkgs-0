From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ostinato: migrate to by-name, refactor
Date: Fri, 26 Jun 2026 17:21:23 +0000
Message-ID: <535747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535747
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `ostinato` network traffic generator by moving and modernizing its Nix expression. The changes update dependencies, improve maintainability, and align the package with current Nixpkgs best practices.

**Refactoring and Modernization:**

* Moved and renamed the package definition from `pkgs/applications/networking/ostinato/default.nix` to `pkgs/by-name/os/ostinato/package.nix`, following the by-name directory structure.
* Updated the package to use the `qt5` attribute set for all Qt dependencies (e.g., `qt5.qtbase`, `qt5.qtscript`, `qt5.qmake`, `qt5.wrapQtAppsHook`), and removed direct references to individual Qt packages.
* Switched the protobuf dependency to `protobuf_21` for improved compatibility and maintainability.
* Added `strictDeps = true` and `__structuredAttrs = true` for stricter dependency checking and improved attribute handling.
* Refactored the derivation to use the `finalAttrs` argument style and replaced `sha256` with `hash` for source and icon fetching, aligning with newer Nix conventions. [[1]](diffhunk://#diff-4ed65a8e19cbe832af26415898e1dee8cabd51752690349b9cb6979e27e65997L6-R52) [[2]](diffhunk://#diff-4ed65a8e19cbe832af26415898e1dee8cabd51752690349b9cb6979e27e65997L95-R99)

**Package Set Integration:**

* Removed the old `ostinato` entry from `pkgs/top-level/all-packages.nix` as the package is now handled through the by-name structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535747
base-commit: 2bb98361f80cf516d4905a4b1062328f8bbf3e03
