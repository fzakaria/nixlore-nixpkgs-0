From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] cudaPackages.cuda_nvcc: wrap nvlink to remove references to the Nix store from its output
Date: Thu, 15 Oct 2026 19:15:11 +0000
Message-ID: <574566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574566
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvlink records its command line in a `.note.nv.tkinfo` note in each cubin it writes, which nvcc embeds in the `.nv_fatbin` section of the binary or object it links. The command line includes the library directories (`-L`), both those from `nvcc.profile` and those passed by the build, and with link-time optimization the NVVM directory (`-nvvmpath`). Everything linked with nvcc (whole-program or `-rdc`, a `nvcc -dlink` object in a static library, statically or dynamically linked) therefore referred to `cuda_nvcc` and the build's dependencies. That's why `nccl`, `gdrcopy`, `libnvshmem`, and `onnxruntime` run `remove-references-to` (#457803), and #573995 would add the same to more packages.

Neither nvlink nor nvcc can omit the note, and it sits inside `.nv_fatbin`, which `patchelf` and `objcopy` can't reach. This wraps nvlink with a small C++23 program, `cudaPackages.cuda_nvcc.nvlinkWrapper`, which is built once with stdenv for every CUDA release and copied into `cuda_nvcc` as `bin/nvlink`, next to the real nvlink, `bin/.nvlink-wrapped`. The program runs nvlink with the same arguments and environment. If nvlink succeeds, it overwrites with `e`s, as `remove-references-to` does, each Nix store hash (32 characters of Nix's base-32 alphabet) in the `.note.nv.tkinfo` sections of the output, reading and rewriting only those sections, which leaves the output's size and layout unchanged. The only part of nvlink's interface it interprets is how the output is named (`-o`, and options files, which nvcc uses for long command lines). It doesn't depend on the note's format or on which arguments nvlink records. It forwards signals, so that nvlink receives each signal once (in a build, nvlink runs in a process group of its own, so a signal sent to the wrapper's process group, e.g. by `timeout`, isn't delivered twice), and passes through nvlink's exit status or fatal signal. Rather than let a reference through, it fails and removes the output, e.g. when the output is malformed or wasn't written by nvlink. nvcc runs the nvlink next to itself, and the wrapper finds `.nvlink-wrapped` next to itself (through `/proc/self/exe`, so also through a symbolic link, e.g. from `cudatoolkit`), so it also applies outside stdenv (`nix develop`, other build systems) and to anything running nvlink directly, such as Clang.

Details are in `pkgs/development/cuda-modules/packages/cuda_nvcc/README.md`. The first commit moves `cuda_nvcc` to a directory without changing it (same `.drv`).

Findings along the way:

- CUDA 12.6 writes no note. 12.8 and 12.9 write it for some architectures (`sm_100`, `sm_120`, `sm_121a`, but not `sm_89` or `sm_90`), and 13 for all of them.
- CUDA 13's nvlink keeps the notes of the cubins it links; CUDA 12's drops them. The wrapper blanks those too.
- nvlink records the basename of `argv[0]` as the tool name, so the wrapper keeps `argv[0]`.
- Nix doesn't see the references in fatbins compressed with `-Xfatbin -compress-all`, but they're still there.
- Clang's `clang-nvlink-wrapper` runs nvlink for relocatable device code (`-fgpu-rdc`) and passes Clang's own library directory, so without the wrapper such a program refers to Clang.
- nvJitLink, nvPTXCompiler, NVRTC, and ptxas record only options in the note, never search paths or other store paths (checked with CUDA 13.4, passing absolute store paths to everything which takes a path), but nvJitLink keeps the notes of the cubins it links. No package in Nixpkgs uses them to produce device code while building. (NVRTC with `-lineinfo` or `-G` puts source paths in the debug information, which isn't the note.)

As a check, the last four commits drop the `cuda_nvcc` workarounds, relying on the wrapper, and keep or add `disallowedRequisites`:

- `cudaPackages.nccl`, `cudaPackages.gdrcopy` (which also removed `cuda_cudart`), and `onnxruntime`: drop `remove-references-to`, keeping their existing `disallowedRequisites`.
- `cudaPackages.libnvshmem`: add `disallowedRequisites = [ cuda_nvcc ]`, which its ucx and openmpi dependencies previously prevented. It still needs `remove-references-to` for `NVSHMEM_BUILD_VARS`, which records `CUDA_HOME`.

All four build against this revision on x86_64-linux (8.9) and aarch64-linux (12.1a) with CUDA 13.4. Without the wrapper, `gdrcopy` and `libnvshmem` fail `disallowedRequisites`. Most of #573995 should be unnecessary too.

## Testing

- `cudaPackages.cuda_nvcc.tests` (new) links with nvcc, nvlink, and Clang and checks the notes with `cuobjdump`. Each test has `disallowedRequisites` on `cuda_nvcc` and `cuda_cudart`.
  - nvcc: a whole-program link, `-rdc` with `-L`, a compressed fatbin (`-Xfatbin -compress-all`, also checking that the note isn't visible to Nix), LTO (CUDA 12.8 and newer), a `-dlink` object, a static executable, an options file, and nvcc under `env -i`.
  - Clang: `-fgpu-rdc` with the new offload driver, which must not refer to Clang either (CUDA 12.8 and 12.9, as Clang 21 can't parse CUDA 13's headers; not on x86_64, where the Clang wrapper passes `-mtls-dialect=gnu2` to the device code, which Clang rejects).
  - nvlink: every spelling of `-o` and options files (quotes, escapes, nesting, lists); output identical to unwrapped nvlink's except for the blanked hashes; notes kept from inputs; `-ghls`; `--version`; nvlink's errors and exit status; `-o /dev/stdout` into a pipe (fails before nvlink runs).
  - `wrapper`: the installed wrapper next to a stand-in for nvlink. It checks exit statuses, arguments and environment, finding nvlink through a symbolic link and failing without it, an inherited ignored `SIGCHLD`, death by signal, forwarding of each signal sent to the wrapper or to its process group, nvlink's process group (and Ctrl-C through a pseudoterminal, where nvlink shares the wrapper's), nvlink not outliving the wrapper, ELF extended section numbering, and each of the wrapper's errors.
- `cudaPackages.cuda_nvcc.gpuCheck` (new) runs a program which launches a kernel from a kernel, linked with `-rdc` and `-rdc -dlto`.
- Ablation: each part of the wrapper disabled or weakened in turn fails at least one test (31 variants of the previous revision, except removing the check that the rewritten output was written successfully, which I couldn't make fail in the sandbox; and, for this revision, the real nvlink in place of the wrapper for the compressed and Clang tests, nvlink sharing the wrapper's process group, blanking with spaces, and finding nvlink from `argv[0]`).
- Fuzzing (libFuzzer with ASan and UBSan): ELF scrubbing, differentially against the previous revision's whole-file implementation (14,984,284 runs in 10 minutes; the only difference, skipping `SHT_NOBITS` sections, which have no contents in the file, is intended), and options-file parsing, which is unchanged (60,343,054 runs). No crashes. After the last change (the section table must fit in the output before anything is written), the ELF fuzzer ran again: 5,779,719 runs, no differences or crashes.
- `clang-tidy`, `cppcheck`, and `g++ -fanalyzer`: nothing beyond reviewed, intentional findings.
- `shellcheck` on `tests/fake-nvlink` and on every test's generated build script, and `ruff` on `tests/signal.py`: clean, except shellcheck's SC2154 warnings for variables the tests set on purpose, and ruff's style rules.

This revision, rebased onto master 6e63cf683048 (which has #574119), on x86_64-linux at 8.9, built through a remote builder:

- `cudaPackages_12_6`, `cudaPackages_12_9`, and `cudaPackages` (13.4) `cuda_nvcc.tests`: all 38 pass, including `nvcc-lto` with CUDA 12.9 (new; the recorded `-nvvmpath` is blanked).
- `cuda_nvcc.gpuCheck` on an RTX 4090 with CUDA 12.9 (now including the `-dlto` program) and 13.4: pass.
- `nccl`, `gdrcopy`, `libnvshmem`, and `onnxruntime` with CUDA 13.4: build, with their `disallowedRequisites`.
- The first commit (the move) gives the same `cuda_nvcc` `.drv` as master for CUDA 12.6, 12.9, and 13.4.

The same revision on aarch64-linux at 12.1a, built on a DGX Spark (GB10):

- `cudaPackages_12_9` and `cudaPackages` (13.4) `cuda_nvcc.tests`: all 27 pass, including `clang-gpu-rdc` and `nvcc-lto` with CUDA 12.9.
- `cuda_nvcc.gpuCheck` with CUDA 12.9 and 13.4: both programs (`-gencode … sm_121a` and `-arch=sm_121a -dlto`) print the expected result on the GB10, run outside the sandbox via nixglhost (the local sandbox has no driver).
- `nccl`, `gdrcopy`, `libnvshmem`, and `onnxruntime` with CUDA 13.4: build, with their `disallowedRequisites`.

| Platform | CUDA | Capabilities | tests | gpuCheck | consumers |
|---|---|---|---|---|---|
| aarch64-linux (GB10) | 12.9, 13.4 | 12.1a | ✅ | ✅ | ✅ 13.4 |
| x86_64-linux (RTX 4090) | 12.6, 12.9, 13.4 | 8.9 | ✅ | ✅ 12.9, 13.4 | ✅ 13.4 |

The previous revision, which differed in blanking with spaces, being built with each CUDA release's host compiler, and finding nvlink by a compiled-in path, also passed the tests on x86_64-linux (8.9 with CUDA 12.6 to 13.4; 10.0 with 12.9; 10.0 and 12.0 with 13.4) and aarch64-linux (12.1a on a GB10 with 12.9 to 13.4; on a Jetson, 8.7 with 12.6 and 12.9, and 11.0 with 13.4), and `gpuCheck` on an RTX 4090 (12.9, 13.0, 13.4) and a GB10 (12.9, 13.4, outside the sandbox via nixglhost).

LTO with CUDA 12 needed #574119, which is now on master; the LTO test and the `gpuCheck`'s LTO program now also run with CUDA 12 (the test from 12.8, where nvlink writes the note).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574566
base-commit: 560a0e606ce5c65a221aa5271c5d46cd16ed9bbc
