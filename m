From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.devpi-{server,ldap,common,client}: fixes
Date: Fri, 27 Feb 2026 19:15:38 +0000
Message-ID: <494912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494912
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra: https://hydra.nixos.org/build/321712858

Fixes #494500 (strange bug where building on 3.13 worked, but no other version did)

1. Split `devpi-server` into a python library and an entry in `pkgs/by-name`. Rationale: `devpi-server` is a ~~floor wax and a dessert topping~~ [library with a standalone CLI](https://devpi.net/docs/devpi/devpi/stable/%2Bd/index.html), was built using `buildPythonApplication`, and was failing to be found as a runtime dependency. Packaging it as a library with a standalone CLI app solved the issue.
2. `python3Packages.devpi-ldap` was having missing dependency issues with build system file `setuptools_changelog_shortener`. Since we're not PyPi, we don't need to embed a generated changelog file. Patched out.
3. Stubbed out code coverage reports.
4. Since we're on pytest, `mock` -> `pytest-mock`
5. Since this is shipping from unstable, disabled the bulk python updater script (these scripts have a tendency to revert packages to the base stable version).
6. Added `packaging-legacy` so each part will complete passthru tests.

Python 3.14 tracker: #475732

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/494912
base-commit: 9042715e7f27fe3c79f83a11e88cd35b5a884ec9
