From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dolfinx: disable kahip on darwin
Date: Wed, 25 Nov 2026 14:35:13 +0000
Message-ID: <593100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593100
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

dolfinx (the C++ core of FEniCS) fails on aarch64-darwin already in the `configurePhase`. Hydra shows failures on Nov 8, Nov 10, Nov 15 and Nov 23.

**Cause:** CMake uses a test program to check whether KaHIP works. This program crashes with `SIGTRAP` in `libparhip_interface.dylib`, more precisely in `gpa_matching::match`.

`libparhip_interface` exports its own `kaffpa` and about 620 further symbols that `libkahip` also exports. If parhip is linked first, the call to `kaffpa` ends up in its copy and crashes there. Linked against `libkahip` only, the same test passes.

**Change:** New option `withKahip ? !stdenv.hostPlatform.isDarwin`. It controls `DOLFINX_ENABLE_KAHIP` and the KaHIP dependency. The cause is explained in a comment.

## Impact

- Linux: no change, no rebuilds.
- darwin: dolfinx does without KaHIP. Partitioning with SCOTCH remains available.

## Tested (aarch64-darwin)

- `dolfinx` and `python313Packages.fenics-dolfinx` build.
- 3083 tests pass (96 skipped, 27 xfail).

The actual cause lies upstream in KaHIP (symbols exported twice). As soon as this is fixed there, the option can be removed again.

Found during the darwin review of #591727 (c-blosc2 update). The failure is unrelated to it and also occurs on master.

ZHF: #584347
cc @qbisi

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---

AI disclosure: AI assistance was used in investigating and creating this fix. The bug analysis, the changes and the test results were reviewed.

This description was written by me in German and machine-translated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/593100
base-commit: 4393c9da22079a525551499accd9248b29932d36
