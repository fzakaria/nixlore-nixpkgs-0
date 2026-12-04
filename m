From: "woeter69" <woeter69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tinycc: fix libtcc pkg-config output paths
Date: Fri, 04 Dec 2026 14:35:05 +0000
Message-ID: <597521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597521
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Resolves #595326

## Problem
* The generated `pkg-config` file for libtcc `libtcc.pc` contains unresolved `dev` and `lib` output placeholders which were not handled properly affecting applications using TinyCC.

* `makePkgconfigItem` generates a file in a separate derivation and only handles the `out` placeholder.

* Applications using `pkg-config` constantly fail to find TinyCC's libraries.

## Implementation

* Replacing the direct output placeholders with @includedir@ and @libdir@ markers, using Boost's existing implementation.
* Moved the actual output placeholders into TinyCC's build env using existing `copyPkgconfigItems` hook to substitute the markers with correct output paths during installation.

### Testing
* Reproduced the issue on revision [2531bcf87](https://github.com/NixOS/nixpkgs/commit/2531bcf87).

* Before the fix, compiling a minimal C program against `libtcc` using `pkg-config` failed.

  ```text
  main.c:1:10: fatal error: libtcc.h: No such file or directory
  ```
* After the fix, compilation, linking and execution succeeded.

  ```text
  ------- ALL TESTS PASSED --------
  PASS: libtcc pkg-config integration
  ```
* Verified that `includedir` and `libdir` resolve to their correct Nix store paths.

* TinyCC's existing test suite passed.

### AI Assistance
ChatGPT (OpenAI GPT-6.2) was used to assist with investigating and development.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] TinyCC's existing installCheckPhase.
  - [x] Custom libtcc pkg-config integration test.
  - [x] Verified includedir and libdir output paths.
  - [x] Compilation, linking and execution against libtcc.
  - [x] nixfmt and git diff --check.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597521
base-commit: ddf0725473cdf78f7613a2edee16e95c4585e872
