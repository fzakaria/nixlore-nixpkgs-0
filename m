From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] rsyslog,rsyslog-light: migrate to by-name, hardcode pname
Date: Sun, 05 Apr 2026 13:27:49 +0000
Message-ID: <506949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506949
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors how the `rsyslog` and `rsyslog-light` packages are defined and managed, improving maintainability and clarity. The main changes involve moving package definitions to a more appropriate location, updating configuration defaults, and simplifying the top-level package file.

**Refactoring and package management:**

* Moved the `rsyslog` package definition from `pkgs/tools/system/rsyslog/default.nix` to `pkgs/by-name/rs/rsyslog/package.nix`, and updated all references accordingly.
* Created a new `rsyslog-light` package in `pkgs/by-name/rs/rsyslog-light/package.nix` that provides a minimal build by disabling a wide range of optional features via overrides.

**Configuration and maintenance improvements:**

* Changed the default values of `withKsi` and `withHadoop` options to `false` in the `rsyslog` package, as these features are currently broken.
* Fixed the source URL in the `rsyslog` package derivation to use the correct filename format (`rsyslog-${version}.tar.gz`).
* Removed the direct definitions and overrides of `rsyslog` and `rsyslog-light` from `pkgs/top-level/all-packages.nix`, delegating their configuration to the new package files for better modularity.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/506949
base-commit: 7a0597d154a4f90b29c0dcd8cb465de0986452a6
