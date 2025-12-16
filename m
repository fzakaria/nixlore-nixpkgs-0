From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shine: 3.1.1 -> 3.1.1-unstable-2023-01-01
Date: Tue, 16 Dec 2025 14:23:29 +0000
Message-ID: <471362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471362
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/toots/shine/compare/3.1.1..ab5e3526b64af1a2eaa43aa6f441a7312e013519

Changelog: https://github.com/toots/shine/blob/ab5e3526b64af1a2eaa43aa6f441a7312e013519/ChangeLog

New version contains commit fixing build with gcc15:
https://github.com/toots/shine/commit/098b9aaa6770a41bdf3f9c049307c1398f04d2d3

Fixes build failure with gcc15:
```
src/lib/l3mdct.c:33:6: error: conflicting types for 'shine_mdct_initialise';
have 'void(shine_global_config *)' {aka 'void(struct shine_global_flags *)'}
   33 | void shine_mdct_initialise(shine_global_config *config)
      |      ^~~~~~~~~~~~~~~~~~~~~
In file included from src/lib/l3mdct.c:4:
src/lib/l3mdct.h:4:6: note: previous declaration of 'shine_mdct_initialise'
with type 'void(void)'
    4 | void shine_mdct_initialise();
      |      ^~~~~~~~~~~~~~~~~~~~~
```
---

Tested build with:
```bash
nix-build --expr 'with import ./. {}; shine.override { stdenv = gcc15Stdenv; }'
```
Part of fixes for gcc15 update:
https://github.com/NixOS/nixpkgs/pull/440456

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/471362
base-commit: 94769fa4909c956bdd897af6cc3defe775d3d83b
