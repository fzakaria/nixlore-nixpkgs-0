From: "friedenberg" <friedenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gomarkdoc 1.1.0 checkPhase regressed between nixpkgs commits 4590696 (2026-03-23) and acd02b8 (2026-05-01)
Date: Mon, 04 May 2026 12:12:28 +0000
Message-ID: <516481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516481
X-GitHub-Login: friedenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue

`pkgs.gomarkdoc` (version 1.1.0) builds cleanly at nixpkgs commit `4590696c8693fea477850fe379a01544293ca4e2` (2026-03-23) but fails its `checkPhase` at every commit I tested between `acd02b8` (2026-05-01) and current `master` (2026-05-04). `pkgs/by-name/go/gomarkdoc/package.nix` itself was not modified across this range — last touched 2026-02-07 (`9380e05c`, the `finalAttrs` refactor) — so the regression comes from one of its transitive dependencies (likely Go, `buildGoModule`, or `stdenv`).

## Reproduction

Reproduces against vanilla `NixOS/nixpkgs` with no overlay involved:
```sh
$ nix build github:NixOS/nixpkgs/4590696c8693fea477850fe379a01544293ca4e2#gomarkdoc
# success

$ nix build github:NixOS/nixpkgs/acd02b8#gomarkdoc
# fails

$ nix build github:NixOS/nixpkgs/master#gomarkdoc
# fails (as of master 2026-05-04)
```
## Failure
```
gomarkdoc> Running phase: checkPhase
gomarkdoc> flag provided but not defined: -mod
gomarkdoc> Usage of goflags:
gomarkdoc>   -tags string
gomarkdoc>
gomarkdoc> flag provided but not defined: -other
gomarkdoc> Usage of goflags:
gomarkdoc>   -tags string
gomarkdoc>
gomarkdoc> open ../.gomarkdoc-empty.yml: no such file or directory
gomarkdoc> FAIL
gomarkdoc> FAIL  github.com/princjef/gomarkdoc/cmd/gomarkdoc  0.025s
```
The flag-not-defined messages come from `cmd/gomarkdoc/command_test.go` deliberately exercising gomarkdoc's `defaultTags()` unknown-flag handling — they're stable across nixpkgs versions and likely benign. The actual failure cause is the `open ../.gomarkdoc-empty.yml: no such file or directory` line — the test references a file at a path that resolves correctly when the checkPhase cwd is `<src>/cmd/gomarkdoc/`, but apparently no longer does in the post-regression build environment.

## Bisect direction

Anyone with bisect bandwidth could narrow this between `4590696` (2026-03-23) and `acd02b8` (2026-05-01). The most likely culprits are changes to:

- `pkgs/build-support/go/module.nix` (`buildGoModule`)
- The default Go version (`pkgs.go`, `pkgs.go_1_NN`)
- `pkgs/stdenv/generic/setup.sh` or related stdenv hooks

## Workaround

For consumers blocked on this:
```nix
# Either disable the check:
pkgs.gomarkdoc.overrideAttrs (_: { doCheck = false; })

# Or pull gomarkdoc from a pinned older nixpkgs:
inputs.nixpkgs-gomarkdoc-pin.url = "github:NixOS/nixpkgs/4590696c8693fea477850fe379a01544293ca4e2";
# ...then use nixpkgs-gomarkdoc-pin.legacyPackages.${system}.gomarkdoc
```
The gomarkdoc binary itself works correctly in both versions — only the bundled checkPhase tests fail.

## Environment

- Linux x86_64
- Reproduced on `NixOS/nixpkgs/master` (2026-05-04), `acd02b8` (2026-05-01)
- gomarkdoc version: 1.1.0 (unchanged across the regression window)

:clown: filed by [Clown](https://github.com/amarbel-llc/clown)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516481
