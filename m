From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-oneapi-toolkit: patch vtune separately
Date: Mon, 28 Sep 2026 11:03:05 +0000
Message-ID: <567830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567830
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

autoPatchelf seeds its library cache with every shared object under the paths it patches, before `buildInputs`. Because the whole toolkit was patched in one pass, every component (compiler, mkl, mpi, tbb, debugger, ...) resolved `libstdc++.so.6`, `libgcc_s.so.1` and `libcrypto.so.3` to the copies bundled with vtune. The bundled libstdc++ (6.0.32) is too old for nixpkgs' level-zero:
```
vtune/2026.2/lib64/libstdc++.so.6: version `CXXABI_1.3.15' not found (required by level-zero-1.32.0/lib/libze_loader.so.1)
```
This breaks `all-binaries-run` at `gdbserver-ze`. It also makes the bundled `sycl-ls` report `No platforms found`: the Level Zero and OpenCL drivers cannot load into a process that already has the old libstdc++. C++ programs built with `intel-oneapi-toolkit.stdenv` are not affected, because their own RUNPATH loads the newer libstdc++ first. C programs are: an OpenMP offload program built with `icx` gets libstdc++ only through `libomptarget.so`, so it loads vtune's copy and offloading fails.

This follows kilyanni's suggestion in https://github.com/NixOS/nixpkgs/pull/567067#issuecomment-5857872944 and runs autoPatchelf twice: first over everything except vtune, then over vtune with the other components added as a search path. vtune keeps its bundled libraries; the other components now resolve libstdc++/libgcc_s from `stdenv.cc.cc` and libcrypto from `openssl`, which are added to `buildInputs`.

Inside vtune, its bundled libraries now take precedence over identical ones from other components; before, the choice depended on autoPatchelf's scan order. This changes six files: `emon`, `sep` and `libamplxe_lua_5.4.so` now load vtune's `libimf.so`; `libirng.so` and `libsvml.so` its `libintlc.so.5`; `libamplxe_dicerresolver_core_2.28.so` its `libtbb`/`libtbbmalloc`. I have not tested these six specifically (`emon`/`sep` need Intel's sampling driver), but since they now use the copies Intel ships with vtune itself, I expect no problems.

This is independent of #567067 (different files, no conflict).

While testing this, I also found a small related fix for OpenCL device discovery: #567831 .

cc @balsoft @kilyanni

### Verification

On x86_64-linux with an AMD Ryzen 9 9950X3D CPU and a pair of Arc Pro B70 (Battlemage) GPUs. VTune analyses were run with `kernel.yama.ptrace_scope=0`; with ptrace restricted, VTune falls back to hardware sampling, which does not support AMD CPUs. Runtime tests on both sides set `OCL_ICD_VENDORS` (the bundled OpenCL loader ignores NixOS's vendor directory; fixed in a separate PR) and add `/run/opengl-driver/lib` and intel-graphics-compiler's `lib` to `LD_LIBRARY_PATH` for Level Zero, which needs changes outside the toolkit.

Smoke tests are built with `intel-oneapi-toolkit.stdenv`, so both sides include #567067, which is needed to compile C++.

#### Fixed

| Test | master | this PR |
|---|---|---|
| `tests.all-binaries-run` | fail | pass |
| `gdbserver-ze --version` | `CXXABI_1.3.15` not found | pass |
| bundled `sycl-ls` | No platforms found | 2 Level Zero + 2 OpenCL GPUs |
| OpenMP offload C program (`OMP_TARGET_OFFLOAD=MANDATORY`, Level Zero and OpenCL plugins) | `omptarget fatal error 1`, core dump | pass on the GPU |

#### Unchanged, pass on both

- `tests.c-compile`, `tests.mkl-libs`, `tests.openmp-compile`
- SYCL vector add (Level Zero, OpenCL)
- oneMKL GPU gemm vs. CPU `cblas_dgemm`
- TBB `parallel_reduce`
- IPP `ippsAdd`
- ippcp crypto_mb RSA x8 vs. OpenSSL 3.6 `BN_mod_exp`
- oneDNN ReLU (GPU)
- oneDPL reduce (GPU)
- Intel MPI allreduce (2 ranks)
- oneCCL allreduce (GPU, 2 ranks)
- `gdb-oneapi --version`, `vtune --version`
- VTune `hotspots` (user-mode sampling), `threading`, `xpu-offload` (SYCL program)
- `ldd` over every ELF file in the output: no dependency is unresolved with this PR that resolved on master. No file outside `vtune/` has a RUNPATH pointing into `vtune/` anymore.

#### Unchanged, fail on both

- `tests.headers-available`, `tests.sycl-compile`: fixed by #567067. With both PRs, all six passthru tests pass.
- VTune `gpu-hotspots`: Metrics Discovery (`libigdmd.so`) is not packaged in nixpkgs.

## AI disclosure

Claude Code with Opus 5.5 medium (Anthropic) investigated the `all-binaries-run` failure and how autoPatchelf picks libraries, wrote the change and the test scripts, and drafted parts of this description. I reviewed the diff and the description in full, and ran the tests above myself. Claude initially reported that VTune analyses could not run without an Intel CPU; I pushed back on that, which led to finding the `kernel.yama.ptrace_scope=0` path.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567830
base-commit: 240f191daa422a34cf86abf3b7731ff268e6e56f
