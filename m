From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cambrinary: migrate to by-name, use PEP517 format
Date: Fri, 08 May 2026 14:35:48 +0000
Message-ID: <518087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518087
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `cambrinary` Python application to align with current Nixpkgs best practices and to simplify dependency management. The package definition is moved, updated to use the `python3Packages` namespace for dependencies, and its registration in the package set is removed, likely in preparation for a new inclusion method.

**Packaging refactor and dependency updates:**

* Moved the package definition for `cambrinary` from `pkgs/applications/misc/cambrinary/default.nix` to `pkgs/by-name/ca/cambrinary/package.nix`, following the new directory structure for Python packages.
* Updated the packaging to use `python3Packages.buildPythonApplication` and referenced dependencies via `python3Packages`, replacing the previous direct references and `buildPythonApplication`.
* Changed the way build and runtime dependencies are specified, using `build-system` and `dependencies` instead of `nativeBuildInputs` and `propagatedBuildInputs` for better compatibility with modern Python packaging in Nix.

**Package set registration:**

* Removed the registration of `cambrinary` from `pkgs/top-level/all-packages.nix`, suggesting it will now be included via the new package set mechanism.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518087
base-commit: 5d87f8d9071bd24bf2a0d2314200c199191f069b
