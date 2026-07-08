From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Wed, 08 Jul 2026 01:55:08 +0000
Message-ID: <539430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #534236.

`pkgsCross.ucrtAarch64.stdenv.cc` failed while bootstrapping compiler-rt for `aarch64-w64-mingw32`. The no-libc stage attempted to build the standalone atomic runtime using pthreads before the MinGW CRT and winpthreads were available.

The initial version of this PR disabled the standalone atomic runtime for Windows entirely. That was too broad: dynamically linked PE modules need to share compiler-rt's lock state through one runtime DLL.

This revision limits the exception to the bootstrap stage:

- `compiler-rt-no-libc` keeps the atomic routines in `builtins.a` and disables pthreads.
- The final MinGW compiler-rt builds the shared atomic DLL and excludes those routines from `builtins.a`.
- MinGW uses compiler-rt's libc-independent locking implementation because winpthreads is unavailable at this point in the bootstrap graph.
- The DLL and import library are installed in the expected outputs, and Clang's linker search path allows ordinary `-latomic` linking.

## Verification

On `x86_64-linux`:

```console
nix build --impure --expr \
  'let pkgs = import ./. {}; in pkgs.pkgsCross.ucrtAarch64.llvmPackages.compiler-rt' \
  --no-link

nix build --impure --expr \
  'let pkgs = import ./. {}; in pkgs.pkgsCross.ucrtAarch64.stdenv.cc' \
  --no-link

nixfmt --check \
  pkgs/development/compilers/llvm/common/compiler-rt/default.nix \
  pkgs/development/compilers/llvm/common/default.nix
```

I also compiled a non-lock-free three-byte atomic operation with the resulting cross compiler using plain `-latomic`. The result is an ARM64 PE executable whose import table references:

```text
libclang_rt.atomic_dynamic-aarch64.dll
__atomic_load
```

The resulting runtime was tested on native Windows on ARM hardware by @greg-hellings: Windows 11 Home 25H2 (build 26200) on a Snapdragon 8cx Gen 2. The distributed binary hashes matched, and the cross-module stress test passed three times with 8 threads and three times with 16 threads. The test alternates non-lock-free three-byte atomic operations between an ARM64 PE executable and helper DLL using the shared compiler-rt atomic DLL.

Results: [8-thread test](https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5287942427), [16-thread test](https://github.com/NixOS/nixpkgs/pull/539430#issuecomment-5287972061).

## Automation disclosure

This is my first nixpkgs contribution, though I have used Nix and NixOS for
several years across development machines and CI systems. OpenAI Codex 5.6 Sol
High assisted with the investigation, patch refinement, PR text, substantive
technical discussion, and preparation of the runtime test.

I manually reviewed the resulting changes and test evidence, understand the
bootstrap-stage versus shared-runtime distinction described above, and take
responsibility for the contribution. The original broader approach was revised
after @mildsunrise identified the cross-module lock-state problem. The resulting
stage-specific design was built on x86_64-linux and independently exercised by
@greg-hellings on native ARM64 Windows hardware with repeated EXE/DLL contention
tests.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits the relevant contribution guidelines.
- [x] Follows the automation/AI policy.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review]: https://github.com/Mic92/nixpkgs-review
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/539430
base-commit: 4817efd8dd373b1c61fec9f7995723b187d79a12
