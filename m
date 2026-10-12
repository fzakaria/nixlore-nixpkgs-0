From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cudaPackages.nvpl_*: fix CMake and pkg-config files with split outputs
Date: Mon, 12 Oct 2026 04:46:52 +0000
Message-ID: <573071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573071
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the NVPL packages usable from CMake and pkg-config with split outputs. Before this change, `find_package(nvpl_blas)` (and the other NVPL packages) always failed, the `.pc` files pointed at `/usr/lib`, and the OpenMP interface layer aborted any program that hadn't already loaded libgomp.

Three commits:

1. **`cudaPackages.buildRedist`: patch pkg-config files in `lib/pkgconfig`.** `unpackCudaPkgConfigDirs` only relocated top-level `pkg-config/` and `pkgconfig/` directories into `share/pkgconfig`, which `patchCudaPkgConfig` rewrites. NVPL ships its `.pc` files in `lib/pkgconfig`, so they were never patched: `prefix=/usr`, `libdir=${prefix}/lib`. The hook now also relocates `lib/pkgconfig`, and rewrites `prefix=/usr` to the dev output.
2. **`cudaPackages.nvpl_*`: point CMake configs at the include and lib outputs.** Every NVPL CMake config finds its headers and libraries with `find_path(... PATHS ${_<name>_search_prefix} NO_DEFAULT_PATH)`, where the search prefix is relative to the config file in the `dev` output. With headers in `include` and libraries in `lib`, this never succeeds. Each package's `postFixup` now replaces the `get_filename_component(... _search_prefix ...)` line with a `set()` of `${!outputInclude:?}/include;${!outputLib:?}` via `substituteInPlace --replace-fail`, the same approach `libcudss` already takes for its config. Applies to `nvpl_{blas,lapack,fft,rand,scalapack,sparse,tensor}`; `nvpl_common` doesn't have the pattern.
3. **`cudaPackages.nvpl_{blas,lapack}`: add libgomp to runpath.** The `*_gomp` interface libraries `dlopen("libgomp.so.1")` by bare soname. Without libgomp already in the process this aborts with `NVPL BLAS interface layer: cannot load libgomp.so.1`. Uses `appendRunpaths`, as `libcufft` and `libcusparse_lt` already do. The libgomp comes from `stdenv`, not `backendStdenv`, matching the libstdc++ buildRedist gives `autoPatchelfHook`: NVPL is prebuilt, so nvcc's compiler constraints don't apply, the rest of the process is built with `stdenv`, and libgomp is backward compatible. (With the default CUDA 13.4 both are GCC 16.2.0, so the derivations are unchanged by this choice.)

The hook change in (1) affects every `buildRedist` package and so rebuilds all of them, but only `.pc` files under `lib/pkgconfig` or with `prefix=/usr` are changed. I diffed every `.pc` and `.cmake` file in all outputs of `cuda_cudart` (which has its own pkg-config fixups), `libcublas`, `libcufft`, `libcurand`, `libnvjitlink` and `cudnn` between master and this branch: they are identical.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux (with `config.cudaSupport = true; config.cudaCapabilities = [ "12.1a" ];`, CUDA 13.4)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - Tested with a probe derivation against this branch that:
    - runs `find_package(<name> REQUIRED)` for all seven packages (each resolves `<name>_INCLUDE_DIR`/`<name>_LIBRARY_DIR` to the `include`/`lib` outputs);
    - prints `pkg-config --libs` for `nvpl-{blas-lp64-omp,lapack-lp64-omp,fftw,rand,sparse,tensor}` (all `-L` paths point at the `lib` outputs);
    - compiles a C program using only `pkg-config --cflags --libs nvpl-blas-lp64-omp nvpl-lapack-lp64-omp` (no explicit OpenMP) and runs it: `cblas_dgemv` and `dgesv_` return the expected results.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573071
base-commit: 14d9cf4ddb2f6be278348451456139da2a5193ca
