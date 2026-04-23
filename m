From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: fix prelude builtins warnings
Date: Thu, 23 Apr 2026 20:57:00 +0000
Message-ID: <512909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512909
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request primarily refactors Nix code by removing unnecessary imports and redundant use of the `builtins` namespace, simplifying expressions, and improving code clarity and maintainability. Most changes involve replacing `builtins.toString` and similar calls with unqualified `toString` (or other functions), and cleaning up unused or redundant imports across various modules and test files.

**Refactoring of builtins usage and import cleanup:**

* Replaced `builtins.toString` and similar qualified calls with unqualified `toString` in multiple files, such as `lib/debug.nix`, `nixos/modules/services/networking/amuled.nix`, `nixos/modules/services/web-apps/goupile.nix`, and others, to simplify expressions and improve readability.

* Removed unnecessary or unused imports of `toString`, `map`, `isNull`, and other builtins from various modules and test files, reducing clutter and potential confusion.

* Replaced `builtins.removeAttrs` and `builtins.dirOf` with unqualified `removeAttrs` and `dirOf` to match the import conventions and reduce verbosity in service modules.

**Modernization and simplification of functional expressions:**

* Updated map and list operations to use unqualified `map` instead of `builtins.map` in networking and service modules, streamlining the code and leveraging existing imports.

**Consistency improvements in error handling:**

* Replaced `builtins.abort` with unqualified `abort` in script checks to maintain consistency with other function usage patterns.

These changes collectively make the codebase more idiomatic, easier to read, and maintain, without altering functionality.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/512909
base-commit: c21e2b8ac8d905041b7595dfb9dd6aef3e82c4be
