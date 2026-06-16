From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvm: build libLLVM with LTO by default (GCC fat-LTO)
Date: Tue, 16 Jun 2026 22:01:21 +0000
Message-ID: <532479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532479
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an `enableLTO` option to the libLLVM derivation (on by default on Linux with a GCC stdenv) so every libLLVM consumer in the tree — clang, rustc, mesa, … — links a link-time-optimized library.

### How

- **GCC full LTO with *fat* LTO objects** (`-flto=auto -ffat-lto-objects`). Fat objects keep the ordinary ELF symbols next to the bitcode, so LLVM's cmake feature tests and plain `ar`/`nm` keep working even though our binutils still doesn't pick up GCC's LTO plugin (the gap #188544 tried to close, which is what breaks plain `-flto` builds in nixpkgs).
- **Every link goes through the gcc driver with `-flto=auto`** (`CMAKE_{EXE,SHARED,MODULE}_LINKER_FLAGS`, which also have to carry `--build-id=sha1` because they replace CMake's LDFLAGS-derived defaults). Without that, a fat object links from its precompiled half and you silently get no LTO at all.
- Since this is a GCC build there is no clang → libLLVM → clang bootstrap cycle, so it can be applied to the *baseline* libLLVM that clang itself links. `doLTO` checks `stdenv.hostPlatform.useLLVM` before `stdenv.cc`: in `useLLVM` package sets `stdenv.cc` *is* this LLVM's own clang, and forcing it there makes clang-unwrapped's `cmakeFlags` evaluate libllvm, which evaluates `stdenv.cc` again — infinite recursion (`pkgsCross.wasi32` and friends).
- `llvm-any-typeid-external-visibility.patch` marks the `llvm::Any::TypeId` statics `LLVM_EXTERNAL_VISIBILITY`; GCC LTO otherwise stops exporting them from `libLLVM.so`, which breaks `Any` type identity across the dylib boundary (llvm/llvm-project#62270). `test/tools/llvm-shlib/typeids.test` is relaxed to also accept the strong-but-default-visible data symbols GCC LTO produces, since those are still preempted to a single definition at load time.

### Cost / benefit

- Size comparison:
  - LTO: 166M
  - non-LTO: 180M

Performance
- opt default<O2>, 12 runs on one generated workload: LTO faster by 4.04%
- opt default<O2>, 10 generated seeds: LTO faster by 2.26%
- opt default<O3>, 10 runs: LTO faster by 3.00%
- llc -O3 on raw stress IR, 7 runs: LTO slower by 6.89%

So the LTO build is measurably faster for optimizer-heavy `opt` workloads, but not universally faster across LLVM tools; this llc workload regressed. Build cost goes up noticeably, since fat objects compile everything twice.

Assisted-By: Claude Opus 4.8 (1M context) <noreply@anthropic.com>
Assisted-By: Opencode ChatGPT 5.5 xHigh

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [/] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  crashed due unrelated build failures
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/532479
base-commit: 67baa7d684576619ba42f35cc05674a424f77878
