From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rocmPackages.clr: do not define __noinline__ for host compilers
Date: Wed, 30 Sep 2026 23:21:39 +0000
Message-ID: <568812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568812
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HIP's `hip/amd_detail/host_defines.h` defines `__noinline__` as an empty macro when a header is compiled by a plain host compiler. libstdc++ 16.2 uses `[[__gnu__::__noinline__]]` in `<format>`, which the macro turns into the invalid `[[__gnu__::]]`, so any host-compiled file that includes a HIP header before `<chrono>` or `<format>` in C++20 mode fails with:
```
format:4550:30: error: expected an identifier for the attribute name [-Wtemplate-body]
```
This is what breaks `python3Packages.torch` with `rocmSupport` since gcc 16 landed on master (the kineto profiler includes HIP headers before `<chrono>`), see #560210. #562330 works around it by pinning torch's ROCm build to `gcc15Stdenv`; with this change that pin can be dropped.

The macro exists for CUDA source compatibility, but `__noinline__` is a reserved identifier and CUDA's own `host_defines.h` only defines it when a CUDA compiler processes the file. The patch drops the host definition the same way. Submitted upstream as ROCm/rocm-systems#12596; the patch is kept as a local file until that is merged, since the upstream commit will still be rebased.

Verified by building all 72 `rocmPackages` (with `clr.localGpuTargets = [ "gfx90a" ]`) against the patched clr, including rocshmem, which uses bare `__noinline__` on `__device__` functions, and by compiling kineto's six ROCm source files with gcc 16.2 against the patched headers without any change to kineto.

Part of #560210; torch additionally needs the aotriton bump and shebang fix from #562330.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy

---
GitHub: https://github.com/NixOS/nixpkgs/pull/568812
base-commit: b90a8f17a9b69a1caa9bc5b0f27c181d942581c6
