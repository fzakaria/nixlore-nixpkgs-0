From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] grails: migrate to by-name, modernize derivation
Date: Sun, 05 Apr 2026 19:06:20 +0000
Message-ID: <507031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507031
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request reorganizes and refactors the packaging for the `grails` package in Nixpkgs. The main focus is on moving the package to the new by-name directory structure and improving the clarity and purity of its JDK dependency handling. The most important changes are:

**Refactoring and Directory Restructuring:**
* Moved the `grails` package from `pkgs/development/web/grails/default.nix` to `pkgs/by-name/gr/grails/package.nix` to follow the by-name directory convention.

**JDK Dependency Handling Improvements:**
* Renamed the `jdk` argument to `grailsJdk` to avoid unintentional injection of `pkgs.jdk` and clarified its usage throughout the package. All references to `jdk` are updated to `grailsJdk`, and the logic for setting `JAVA_HOME` in the wrapper script is updated accordingly.

**Derivation Modernization:**
* Updated the derivation to use the argument form `stdenv.mkDerivation (finalAttrs: { ... })` instead of the deprecated `rec` form, and used `finalAttrs.version` in the `src` URL for better maintainability.

**Top-level Package List Cleanup:**
* Removed the old reference to `grails` from `pkgs/top-level/all-packages.nix`, as part of the migration to the new directory structure.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/507031
base-commit: 26f5e10f11381dfc88b525df9a1fab9cc2a84759
