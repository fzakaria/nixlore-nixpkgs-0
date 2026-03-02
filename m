From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] git-annex-metadata-gui: migrate to by-name, modernize, switch to PEP517
Date: Mon, 02 Mar 2026 14:13:19 +0000
Message-ID: <495846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495846
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of `git-annex-metadata-gui` to modernize its Python build process and update its location in the repository. The main changes involve switching to the `python3Packages.buildPythonApplication` style, adopting the new dependency specification, and relocating the package to the by-name directory.

**Packaging modernization:**

* Refactored `git-annex-metadata-gui` to use `python3Packages.buildPythonApplication` with the `pyproject` format and explicit `build-system` declaration, aligning with modern Python packaging standards.
* Updated dependency specification from `propagatedBuildInputs` to the new `dependencies` attribute, referencing dependencies via `python3Packages`.
* Changed the source hash to the new format and updated the source reference to use `tag` instead of `rev`.

**Repository structure:**

* Moved the package definition from `pkgs/applications/version-management/git-annex-metadata-gui/default.nix` to `pkgs/by-name/gi/git-annex-metadata-gui/package.nix` for improved organization.

**Top-level package list cleanup:**

* Removed the old top-level reference to `git-annex-metadata-gui` in `all-packages.nix`, reflecting the updated packaging approach.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/495846
base-commit: 137489f271944ebb836943b64267ed1cbf3e4cbe
