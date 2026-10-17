From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-compute-runtime: set RUNPATH of the Level Zero driver
Date: Sat, 17 Oct 2026 07:13:16 +0000
Message-ID: <575155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575155
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libze_intel_gpu.so` dlopens `libigc.so.2` and `libigdfcl.so.2` from `intel-graphics-compiler`, but only `libigdrcl.so` (OpenCL) had them in its RUNPATH. Without `LD_LIBRARY_PATH`, Level Zero aborts during `zeInit`:
```
Abort was called at 1205 line in file:
/build/source/shared/source/command_stream/command_stream_receiver.cpp
```
This passes `libze_intel_gpu.so.1` to the same `patchelf --set-rpath` call as `libigdrcl.so`. This is one of the Level Zero follow-ups mentioned in #567831.

A full run without any environment variables also needs #575154, which makes the `level-zero` loader find drivers in `/run/opengl-driver/lib`.

### Verification

On x86_64-linux with an AMD Ryzen 9 9950X3D CPU and a pair of Arc Pro B70 (Battlemage) GPUs, without `LD_LIBRARY_PATH` unless noted. The test program calls `zeInit`, lists the devices and creates a module from a small SPIR-V kernel. To use the fixed driver without rebuilding the system, `/run/opengl-driver` was replaced by a copy pointing to it with bubblewrap, or the driver was selected with `ZE_ENABLE_ALT_DRIVERS`.

| Test | master | this PR |
|---|---|---|
| test program, current loader, `LD_LIBRARY_PATH=/run/opengl-driver/lib` | aborts | pass, 2 devices |
| test program, current loader, `ZE_ENABLE_ALT_DRIVERS` | aborts | pass, 2 devices |
| test program, `level-zero` fix | aborts | pass, 2 devices |
| `llama-bench -sm layer` with a llama.cpp SYCL build based on my overlay, without its `LD_LIBRARY_PATH` wrapper, `level-zero` fix | aborts | runs on both GPUs through Level Zero |
| `clinfo -l` through `libigdrcl.so` | 2 GPUs | 2 GPUs |

`libigdrcl.so` and `libze_intel_gpu.so` now have the same RUNPATH, and `libze_intel_gpu.so.1` is still a symlink.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575155
base-commit: bbad325d2ba0ab9ba1a7e41006c6edaa91b33840
