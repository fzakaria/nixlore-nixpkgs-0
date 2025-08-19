From: "joslynesser" <joslynesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spacetimedb: provide GIT_HASH at compile time for codegen in 1.3.0
Date: Tue, 19 Aug 2025 21:13:58 +0000
Message-ID: <435103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435103
X-GitHub-Login: joslynesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SpacetimeDB now uses `GIT_HASH` (provided at compile time) in `1.3.0` (see https://github.com/clockworklabs/SpacetimeDB/pull/2673)

Before this fix, generated code comments look like:
```
// This was generated using spacetimedb cli version 1.3.0 (commit ).
```
After this fix:
```
// This was generated using spacetimedb cli version 1.3.0 (commit e107144998a2ca83ae87f905ff8a6eb5a50ff504).
```
`spacetime --version` before fix:
```
spacetime Path: /nix/store/8xw2hnrl0f7481a7fybak781rd3mqg6h-spacetimedb-1.3.0/bin/spacetime
Commit: 
spacetimedb tool version 1.3.0; spacetimedb-lib version 1.3.0;
```
`spacetime --version` after fix:
```
spacetime Path: /nix/store/65z5g0vi9slzqxlzdv4df2c7plnpfa7h-spacetimedb-1.3.0/bin/spacetime
Commit: e107144998a2ca83ae87f905ff8a6eb5a50ff504
spacetimedb tool version 1.3.0; spacetimedb-lib version 1.3.0;
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/435103
base-commit: bdcfde497a932bcda39802d15f36d181d217a8be
