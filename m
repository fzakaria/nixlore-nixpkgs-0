From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.libcst: 1.8.6 -> 1.9.0
Date: Wed, 30 Sep 2026 21:57:09 +0000
Message-ID: <568792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568792
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package update to the latest release:
https://github.com/Instagram/LibCST/releases/tag/v1.9.0

Adds Python 3.15 support, new `CodemodCommand` helpers for adding/removing
imports, recognition of Python 3.14 parser configurations, and a fix for
trailing commas after `**rest` in class patterns.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. *(none exist for this package)*
  - [x] [Package tests] at `passthru.tests`. *(`passthru.tests.pytest`: 2138
passed, 14 skipped, 2 xfailed, 1 failed. The single failure —
`test_codemod_formatter_error_input` — also fails identically for libcst
1.8.6 on the same staging base, so it is pre-existing and caused by the newer
`black` in nixpkgs, not by this update.)*
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core"
functionality.
- [ ] Ran `nixpkgs-review` on this PR. *(not run: 1,389 rebuilds — see
labels)*
- [x] Tested basic functionality of all binary files, usually in
`./result/bin/`. *(pure library, no binaries; verified parsing via
`libcst.parse_module` and the native Rust parser in a python3 environment)*
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking. *(minor version
bump, backwards-compatible per upstream changelog)*
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and
other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568792
base-commit: 80d8492d82791e625f078157ca69c65e3d9819b7
