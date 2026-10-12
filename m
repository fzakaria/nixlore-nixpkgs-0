From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.cupti-python: init at 13.4.0
Date: Mon, 12 Oct 2026 21:30:43 +0000
Message-ID: <573385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573385
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [`cupti-python`](https://docs.nvidia.com/cupti-python/), NVIDIA's Python API for the CUDA Profiling Tools Interface, from NVIDIA's binary wheels (cp311–cp314, x86_64-linux and aarch64-linux). It has no source release. PyTorch's `torch.profiler._cupti` imports it when installed.

Packaging notes:
- **License:** this adds `lib.licenses.nvidiaCuptiPython` with `free = false; redistributable = false;`. The agreement allows conditional distribution (§1.1(c)) but forbids modifying the software (§2.4), and the package patches the binaries. This is the same conclusion `nvidiaCutlassDsl` reached.
- **Finding libcupti:**
  - The extension loads libcupti at run time with `cuda.pathfinder.load_nvidia_dynamic_lib("cupti")`. That looks in pip and conda layouts, `CUDA_HOME` and the default linker paths, but first returns a copy that's already loaded.
  - `preFixup` adds `libcupti.so.13` as a `NEEDED` entry of `cupti/_internal/cupti.*.so`, and `autoPatchelfHook` puts `cudaPackages.cuda_cupti` on its RUNPATH.
  - The `nvidia-cuda-cupti` wheel dependency is replaced by `cuda_cupti`.
- **CUDA version:** marked `broken` outside CUDA 13.4–13.x. The wheels require `nvidia-cuda-cupti~=13.4` and load `libcupti.so.13`; for example, `cudaPackages_13_0` evaluates as broken.
- **Update script:** each wheel is exposed as `passthru.srcs."<system>-<cpXY>"`, and `passthru.updateScript` runs `nix-update` with `--no-src` and one `--subpackage` per wheel, the same pattern `mlx` uses. `--override-filename` is needed because fetcher derivations carry no position; without it, nix-update bumps the version but silently skips the hashes.
- **Tests:** `passthru.testers.cuda.vectorAddDrv` (a `cudaPackages.writeGpuTestPython` tester) runs the wheel's own `cupti-python-samples/CuptiVectorAddDrv.py --profile`. It compiles a kernel with NVRTC, launches it under CUPTI activity tracing, and checks for `verify_result: PASS` and a `CONCURRENT_KERNEL` activity record. `passthru.tests.cuda.vectorAddDrv` is its `gpuCheck` (`requiredSystemFeatures = [ "cuda" ]`). There's no upstream test suite: the package has no public source.

## Things done

- Built on platform:
  - [x] x86_64-linux (`config.cudaSupport = true;`, on a remote builder; `pythonImportsCheck`)
  - [x] aarch64-linux (`config.cudaSupport = true;`, CUDA 13.4, Python 3.14)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`: `passthru.tests.cuda.vectorAddDrv` (the tester's `gpuCheck`) passes, built with `nix build --option sandbox false` on a GB10 (SM 12.1, Ubuntu, driver 615.71.09) whose `system-features` include `cuda`. The host isn't NixOS, so I copied its driver libraries into `/run/opengl-driver/lib` (with `RUNPATH=$ORIGIN`, as the NixOS driver package has). The Nixpkgs used had my other open CUDA PRs applied (#573069, #573071, #573342, #573349, #573384, #573385, #573245, #559522), plus a newer torch (2.14, scikit-build-core) in place of `python3Packages.torch`. Not run inside the sandbox. The tester itself also passes when run directly under nixglhost.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - On a GB10 (driver 615.71.09, through nixglhost), together with #573342:
    - the wheel's own `cupti-python-samples/CuptiVectorAddDrv.py --profile` prints CUPTI activity records (`CONCURRENT_KERNEL vector_add`, `MEMCPY`, `DRIVER cuLaunchKernel`, …) and `verify_result: PASS`;
    - the mapped `libcupti` is `…-cuda13.4-cuda_cupti-13.4.92-lib/lib/libcupti.so.2026.3.1`.
  - The sample needs #573342 on non-NixOS hosts, because it initialises the driver through `cuda.bindings`.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

This change and PR description were prepared with Claude Code (Claude Opus 5.5).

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573385
base-commit: 1e184914bcdaa260539f7482dd82057fce5141c7
