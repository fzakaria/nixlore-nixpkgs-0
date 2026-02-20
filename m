From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] osmscout-server: migrate to by-name
Date: Fri, 20 Feb 2026 18:23:13 +0000
Message-ID: <492542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492542
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging for `osmscout-server` to improve dependency management and update its location in the repository. The main changes involve moving the package definition, updating its dependencies to use the `libsForQt5` set, and improving how `protobuf` and `abseil-cpp` are handled.

**Refactoring and package relocation:**
* Moved the `osmscout-server` package definition from `pkgs/applications/misc/osmscout-server/default.nix` to `pkgs/by-name/os/osmscout-server/package.nix` for better organization.

**Dependency updates and improvements:**
* Updated Qt-related dependencies to use the `libsForQt5` set, ensuring better compatibility and reducing redundancy in specifying Qt packages.

* Switched from `protobuf` to `protobuf_21` and introduced a custom override to ensure it uses a compatible version of `abseil-cpp` with C++17 support.

* Updated the package inputs to use these new dependency versions and overrides, improving build reliability.

**Repository maintenance:**
* Removed the old `osmscout-server` package definition from `all-packages.nix`, as it is now referenced by its new location and with improved dependency handling.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/492542
base-commit: 821c34f5243961c9870df27df4f30bc8d4260652
