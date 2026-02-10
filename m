From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] anilibria-winmaclinux: migrate to by-name, modernize
Date: Tue, 10 Feb 2026 14:41:04 +0000
Message-ID: <489107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489107
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `anilibria-winmaclinux` application to better align with Nixpkgs conventions and improve maintainability. The package has been moved to the `pkgs/by-name` directory, updated to use `libsForQt5` for all Qt dependencies, and modernized with the use of the `finalAttrs` argument style. Additionally, some minor cleanups and improvements were made to the desktop entry and metadata.

**Refactoring and modernization:**

* Moved the package from `pkgs/applications/video/anilibria-winmaclinux/default.nix` to `pkgs/by-name/an/anilibria-winmaclinux/package.nix`, following the by-name directory structure.
* Updated the derivation to use the `finalAttrs` argument style instead of `rec`, which is the recommended modern approach in Nixpkgs.
* Switched all Qt-related dependencies and build hooks to use `libsForQt5` (e.g., `libsForQt5.qmake`, `libsForQt5.qtbase`), ensuring better compatibility and maintainability.

**Desktop entry and metadata improvements:**

* Cleaned up the desktop entry by hardcoding values such as `desktopName` and `exec`, and referencing `finalAttrs.meta.description` for the comment field.
* Updated the `platforms` metadata to inherit from `libsForQt5.qtbase.meta` instead of the old `qtbase`.

**Top-level package cleanup:**

* Removed the old reference to `anilibria-winmaclinux` in `pkgs/top-level/all-packages.nix`, as the package is now handled via the new structure.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/489107
base-commit: c8c76bf305132e8dade1a7db64c5cc300d04bbad
