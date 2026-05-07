From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] gwenhywfar,libchipcard,aqbanking: migrate to by-name, add updateScript
Date: Thu, 07 May 2026 15:13:23 +0000
Message-ID: <517721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request restructures and modernizes the packaging of the `aqbanking`, `gwenhywfar`, and `libchipcard` libraries in the Nixpkgs repository. The main improvements are the migration of these packages to the `pkgs/by-name` directory, the removal of the old `sources.nix` indirection, and the addition of automated update scripts for easier maintenance. This results in a more maintainable, discoverable, and up-to-date packaging setup.

**Migration and cleanup:**

* Moved the `aqbanking`, `gwenhywfar`, and `libchipcard` packages from `pkgs/development/libraries/aqbanking/` to the new `pkgs/by-name/` directory structure, with each package now having its own `package.nix` file.

* Removed the old `sources.nix` file and all previous package files (`default.nix`, `gwenhywfar.nix`, `libchipcard.nix`) that relied on it, simplifying the package definitions and reducing indirection.

**Automation and maintainability:**

* Added `updateScript` attributes to each package, providing a nix-shell script that automatically fetches the latest version and updates the package file with the correct version, releaseId, and hash. This makes it easier to keep the packages up to date.

**Top-level package references:**

* Updated `pkgs/top-level/all-packages.nix` to remove references to the old package paths, since the packages are now available via the `by-name` convention.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/517721
base-commit: 00370fc980849ff1fa35bcc2028965255c5c476d
