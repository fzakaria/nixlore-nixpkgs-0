From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linode-cli: migrate to by-name, modernize
Date: Tue, 10 Feb 2026 01:55:55 +0000
Message-ID: <488924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488924
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `linode-cli` Python application to modernize its build process and improve maintainability. The main changes involve migrating the package definition to a new location, updating it to use `python3Packages` for dependencies, and switching to a more idiomatic build approach for Python projects.

Packaging modernization:

* Migrated the package definition from `pkgs/tools/virtualization/linode-cli/default.nix` to `pkgs/by-name/li/linode-cli/package.nix`, and updated the build process to use `python3Packages.buildPythonApplication` with a `finalAttrs` function for improved flexibility and maintainability.
* Replaced manual dependency listing with `python3Packages` references in the `dependencies` array, ensuring all Python dependencies are properly sourced and reducing duplication.

Build process improvements:

* Updated build steps to reference `finalAttrs.version` instead of the previous `version` variable, ensuring consistency throughout the build and install phases.
* Changed the `meta.changelog` field to use `finalAttrs.version` for accurate release linking.
* Updated the package invocation in `pkgs/top-level/all-packages.nix` to remove the old reference, reflecting the migration and cleanup.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/488924
base-commit: 1db42ad9fbd0421f880db0b75cb2e8758bbf9b20
