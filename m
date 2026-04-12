From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] {dapl,dapl-native}: migrate to by-name
Date: Sun, 12 Apr 2026 01:35:45 +0000
Message-ID: <509148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509148
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request refactors the packaging of the `dapl` (Dzaima APL) interpreter to improve maintainability and align with Nixpkgs conventions. The main changes involve moving and renaming files, updating the build logic, and simplifying how `dapl` and its native image variant are defined.

**Refactoring and package reorganization:**

* Moved and renamed the `dapl` package definition from `pkgs/development/interpreters/dzaima-apl/default.nix` to `pkgs/by-name/da/dapl/package.nix`, and updated the code to use `stdenvNoCC` and `jre` instead of `stdenv` and `jdk` for improved clarity and correctness.
* Removed direct references to `dapl` and `dapl-native` from `pkgs/top-level/all-packages.nix`, likely in favor of the new by-name structure.

**Native image build improvements:**

* Added a new `pkgs/by-name/da/dapl-native/package.nix` file to define the native image build of `dapl` using GraalVM, leveraging the override mechanism for cleaner configuration.

These changes make the package definitions more modular and easier to maintain, while also aligning with current Nixpkgs best practices.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509148
base-commit: fb5c4451d5cf2f886dd2ef8c92704001a591a454
