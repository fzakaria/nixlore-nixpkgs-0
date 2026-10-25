From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cudaPackages.cutlass: 4.7.1 -> 4.8.1
Date: Sun, 25 Oct 2026 02:02:29 +0000
Message-ID: <578598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578598
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `cudaPackages.cutlass` from 4.7.1 to [4.8.1](https://github.com/NVIDIA/cutlass/releases/tag/v4.8.1) ([changelog](https://github.com/NVIDIA/cutlass/blob/v4.8.1/CHANGELOG.md)), and keeps its update script from picking pre-release tags. Supersedes https://github.com/NixOS/nixpkgs/pull/560392 (r-ryantm's 4.7.1 -> 4.8.0dev, a dev release).

Three commits:

1. **`cudaPackages.cutlass: ignore pre-release tags in updateScript`:** CUTLASS tagged `v4.8.0dev`, which `gitUpdater` took as the newest version. `ignoredVersions = "dev|rc"` skips it; `v4.8.0dev` is the only non-numeric tag in the repository.
2. **`cudaPackages.cutlass: 4.7.1 -> 4.8.1`:** version and hash. The C++ side of 4.8 adds initial Rubin (SM107) support. The build files changed only in the supported-architecture lists (`107a`/`107f` from CUDA 13.4; `121`/`121a` now need CUDA 12.9 instead of 12.8) and the version strings, so the expression needs nothing else. The files the expression patches (`CUDA.cmake`, `python/cutlass_cppgen/__init__.py`'s `cuda_install_path`, `python/cutlass_cppgen/backend/compiler.py`) apply unchanged.
3. **`cudaPackages.cutlass: fix the unit test build; add gpuCheck`:** the unit tests (`doCheck`) have never built in Nixpkgs: they use the utility headers in `tools/util` (the `cutlass_tools_util_includes` target), which CMake only adds with `CUTLASS_ENABLE_TOOLS`, so the build failed with `cutlass/util/device_memory.h: No such file or directory`. `CUTLASS_ENABLE_TOOLS` is now on when `doCheck` is set, with `CUTLASS_ENABLE_LIBRARY` (and so the profiler) still off unless `enableTools` is set. `passthru.gpuCheck` (`doCheck = true`) replaces the commented-out TODO.

## Testing

On x86_64-linux, with `config.cudaSupport = true` and `cudaCapabilities = [ "8.9" ]`, through a remote builder:

- `cutlass` (with its `dist` wheel) builds for `cudaPackages_12_6`, `12_8`, `12_9`, `13_0`, `13_1`, `13_2`, `13_3` and `13_4`.
- The direct consumers of `cudaPackages.cutlass` build:
  - `mistral-rs` (CUDA 13.4), which compiles its CUDA kernels against it, including 53 flash-attention kernels: its tests give 2313 passed, 0 failed, 29 ignored.
  - `python3Packages.deepspeed`, which points its evoformer attention op builder at `${cutlass}/include/cutlass` (present in 4.8.1's output): 1326 passed, 1771 skipped, 2 xfailed.
- Update script: run from 4.7.1 (on master plus the first commit), it updated `version` to 4.8.1 with the same hash as above. Applying its tag selection to the real tag list without `v4.8.0` and `v4.8.1` (the tags present when #560392 was opened), it picks 4.8.0dev without the filter and 4.7.1 with it.

`cudaPackages.cutlass.gpuCheck` (CUTLASS's GPU unit tests, CUDA 13.4):

- x86_64-linux, `cudaCapabilities = [ "8.9" ]`, in the Nix sandbox on an RTX 4090: `100% tests passed out of 95` (ctest, 724.66 s).
- aarch64-linux, `cudaCapabilities = [ "12.1a" ]`, on a GB10 (Ubuntu): built in the sandbox, which has no GPU driver there, so the tests failed with `CUDA driver is a stub library`; the 98 test executables from the kept build directory then ran outside the sandbox through `nixglhost`: all 98 exited 0, with 3522 gtest cases passed, 0 failed and 33 skipped (45 executables hold only tests for other architectures, such as SM100, and run none).
- Without the third commit, the test build fails with `cutlass/util/device_memory.h: No such file or directory`.

After the third commit, `cutlass` (CUDA 12.6 and 13.4, 8.9) was rebuilt; the consumer results above are from the second commit, before `CUTLASS_ENABLE_LIBRARY` was set explicitly (which doesn't change what is built or installed when the tools are off).

Not run: deepspeed's evoformer op, which compiles against CUTLASS at run time.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (`gpuCheck`, 12.1a)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests]: `passthru.gpuCheck` (needs a GPU, so not under `passthru.tests`).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578598
base-commit: 96daf2fbec9408c3eef1b9ac4cf4fb67f8358245
