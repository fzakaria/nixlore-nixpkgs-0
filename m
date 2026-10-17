From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] level-zero: find drivers in /run/opengl-driver/lib
Date: Sat, 17 Oct 2026 07:13:13 +0000
Message-ID: <575154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575154
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1.26.0 the Level Zero loader dlopens a known driver such as `libze_intel_gpu.so.1` only after finding the file in `LD_LIBRARY_PATH`, a fixed list of directories (`/lib`, `/usr/lib`, ...) or `/etc/ld.so.conf`. The check ignores RUNPATH, so the `/run/opengl-driver/lib` entry that `addDriverRunpath` adds to `libze_loader.so` is never reached. On NixOS, `zeInit` returns `ZE_RESULT_ERROR_UNINITIALIZED` (`0x78000001`) unless `LD_LIBRARY_PATH` is set.

This adds `/run/opengl-driver/lib` to that list with a small patch, right after the `LD_LIBRARY_PATH` entries. This is one of the Level Zero follow-ups mentioned in #567831.

A full run also needs #575155, which adds IGC to the RUNPATH of `libze_intel_gpu.so` in `intel-compute-runtime`.

### Verification

On x86_64-linux with an AMD Ryzen 9 9950X3D CPU and a pair of Arc Pro B70 (Battlemage) GPUs, without `LD_LIBRARY_PATH`. The test program calls `zeInit`, lists the devices and creates a module from a small SPIR-V kernel. To test together with the `intel-compute-runtime` fix without rebuilding the system, `/run/opengl-driver` was replaced by a copy pointing to the fixed driver with bubblewrap.

| Test | master | this PR | + `intel-compute-runtime` fix |
|---|---|---|---|
| test program | `zeInit` fails with `0x78000001` | driver found, aborts in `intel-compute-runtime` | pass, 2 devices |
| `llama-bench -sm layer` with a llama.cpp SYCL build based on my overlay, without its `LD_LIBRARY_PATH` wrapper | no Level Zero devices, falls back to OpenCL and aborts with `Experimental P2P feature is not implemented for OpenCL adapter` | aborts in `intel-compute-runtime` | runs on both GPUs through Level Zero |

## AI disclosure

Claude Code with Opus 5.5 medium (Anthropic) found the cause, including the upstream change that introduced the check (oneapi-src/level-zero@44fba791f9), wrote the fix and the test program, and drafted parts of this description. I decided to carry it as a plain patch file with the path written out, instead of `substituteInPlace` or `replaceVars`. I reviewed the diff and the description in full.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575154
base-commit: bbad325d2ba0ab9ba1a7e41006c6edaa91b33840
