From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] [testing] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Wed, 24 Sep 2025 03:38:33 +0000
Message-ID: <445695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445695
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is stacked on the discussion in #444225 to include
- 3666b8aee9e5f7d6343f97a494ac6c547d6f37d2
  - the original updates to the unified duckdb package hashes (impacting duckdb and python3Packages.duckdb) from https://github.com/NixOS/nixpkgs/commit/e78be6fd515e39485ec4bfbffea8d0d94b63270b
  - duckdb derivation update proposals from https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3323599695
- 35c1c7fa4c666f8836f4338752d7b9d5c958cb92
  - a slightly refactored version of [pkgs/development/python-modules/duckdb/default.nix](https://github.com/NixOS/nixpkgs/blob/55f2008c61bb08349991e052ee64bd49c5483fd1/pkgs/development/python-modules/duckdb/default.nix) to address https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3316083087, which notes the upstream migration from a monorepo that vendored the python package in `tools/pythonpkg` to a [separate repository hosting the python package source](https://github.com/duckdb/duckdb-python) with a slightly modified build system.

This is necessary since updates to the package hashes in

https://github.com/NixOS/nixpkgs/blob/af9aee2c96f85b61e0b7f34461b6fc6365e7af1d/pkgs/by-name/du/duckdb/versions.json#L1-L5

automatically propagate to both the duckdb and python3Packages.duckdb derivations and the current python3Packages.duckdb derivation depends on the presence of `tools/pythonpkg` in the upstream monorepo up to v1.3.2.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/445695
base-commit: 90debb41655d5aa090678d0baaa754655ec179b7
