From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] reposilite: move plugins to passthru
Date: Fri, 24 Apr 2026 16:31:05 +0000
Message-ID: <513119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513119
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors how Reposilite plugins are accessed and referenced in NixOS modules and packages. The main change is to move the `reposilitePlugins` attribute under `reposilite.plugins`, update all references accordingly, and add an alias for backward compatibility. This makes the structure more consistent with other package sets and simplifies plugin usage.

**Refactoring plugin access and references:**

* Moved the `reposilitePlugins` attribute from a top-level package in `pkgs` to `reposilite.plugins`, and updated the NixOS module option example and test to use `pkgs.reposilite.plugins` instead of `pkgs.reposilitePlugins`

* Added `plugins` to the `passthru` attributes of the `reposilite` package, exposing all plugins via `reposilite.plugins`.
* Removed the top-level `reposilitePlugins` attribute from `all-packages.nix` to avoid duplication and potential confusion.
* Added an alias in `aliases.nix` so that `reposilitePlugins` still points to `reposilite.plugins`, ensuring backward compatibility for users of the old attribute.

**Internal code improvements:**

* Updated the `reposilite` package derivation to use `callPackage` for plugin handling, improving maintainability.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/513119
base-commit: 9fbfe38ef3db396b357c3438c016d0dbc8cb7129
