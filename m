From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-compute-runtime-legacy1: fix use-after-free in IGC SPIR-V translator
Date: Fri, 06 Nov 2026 04:23:54 +0000
Message-ID: <583861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583861
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SPIR-V translator in the IGC used by this package reads freed memory in `OCLToSPIRVBase::runOCLToSPIRV`. Depending on what the allocator leaves in that memory, kernel compilation can crash. On a Coffee Lake host, this killed the Frigate detector during OpenVINO GPU model compilation.

This applies upstream commit [aea1ac7](https://github.com/KhronosGroup/SPIRV-LLVM-Translator/commit/aea1ac74ed4301df12adbffff535f72f37d0bb13). The fix is not on the translator's `llvm_release_160` branch, and no bump is available: the 16 and 17 branches are unfixed, 18 and later need a newer LLVM, and IGC 2.36 and later drop 8th Gen support.

Part of #583806. The main `intel-graphics-compiler` package has the same bug and is not changed here.

The upstream backport request is https://github.com/KhronosGroup/SPIRV-LLVM-Translator/issues/4151.

Rebuilds: IGC and `intel-compute-runtime-legacy1`. No other package depends on it.

Testing on x86_64-linux, comparing this change on commit 62b0340ae with that commit unpatched. Each side used its own runtime and IGC, confirmed by the store paths of the loaded libraries.

| Test | Unpatched | Patched |
|---|---|---|
| `ocloc` compile with `MALLOC_PERTURB_` 1, 2, 3 | 9 of 9 failed | 0 of 9 failed |
| Valgrind errors, one `ocloc` compile | 40 | 0 |
| Kernel replay on the GPU, 12 threads | 26 of 100 failed | 0 of 100 failed |
| OpenVINO GPU model compile, cold cache | 31 of 50 failed | 0 of 50 failed |
| Same compile inside Frigate's `FrigateProcess` | 12 of 25 failed | 0 of 25 failed |

Of the 26 replay failures, 13 were segmentation faults, 12 were aborts and one was exit code 3. Replay runs alternated between the two builds. Without `MALLOC_PERTURB_`, and with fill byte 165, both builds passed `ocloc` 3 of 3, so the crash depends on the contents of the freed memory.

The patch does not change compiler output. 21 kernels compiled by `ocloc` for `cfl` gave byte-identical `.spv` and `.bin` output with and without it.

This tree also ran in an unmodified Frigate 0.18.2 service. Ten cold starts had no faults, and each loaded this IGC and compiled all 20 kernels.

`ocloc` needs `LD_LIBRARY_PATH` set to the IGC lib directory because of a separate bug, addressed in https://github.com/NixOS/nixpkgs/pull/576944#issuecomment-6677020957. These `ocloc` tests set it.

This summary was drafted with Claude Code (Claude Opus 5.5).

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583861
base-commit: da2ac47ef6079beae58bdbe91a769f9d2178a0cf
