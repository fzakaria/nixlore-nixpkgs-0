From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-oneapi-toolkit: drop fortify from device code
Date: Sat, 17 Oct 2026 07:13:18 +0000
Message-ID: <575156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575156
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With fortify, glibc headers turn `memcpy` and similar calls into `__memcpy_chk` and friends, also in device code. The GPU driver has no such functions, so it fails to compile the kernels at runtime:
```
error : unresolved external symbol __memcpy_chk at offset 348 in instructions segment #0 (aka kernel : _ZTSZ4mainEUlvE_)
```
Packages built with `intel-oneapi-toolkit.stdenv` currently need `hardeningDisable = [ "fortify" "fortify3" ]`, which also drops fortify from host code.

This undefines `_FORTIFY_SOURCE` for device compilations only, with `-Xarch_device -U_FORTIFY_SOURCE` in the wrapper's `cc-cflags`. `-Xarch_device` applies to every device compilation, so this also covers several `-fsycl-targets` and OpenMP offload. Passing it on the command line has no effect, because cc-wrapper adds `-D_FORTIFY_SOURCE` after the command-line arguments; `cc-cflags` come after that. `--start-no-unused-arguments` keeps compilations without `-fsycl` free of unused-argument warnings, which would otherwise fail builds with `-Werror`.

The toolkit derivation itself is unchanged; only `intel-oneapi-toolkit.stdenv` and its tests are rebuilt.

### Verification

On x86_64-linux with an AMD Ryzen 9 9950X3D CPU and a pair of Arc Pro B70 (Battlemage) GPUs. The test programs run a SYCL kernel and an OpenMP target region that copy with `memcpy` through a fixed-size local buffer.

| Test | master | this PR |
|---|---|---|
| SYCL test program | `unresolved external symbol __memcpy_chk`, abort | pass |
| OpenMP offload test program, `LIBOMPTARGET_PLUGIN=OPENCL` | `a provided binary image is malformed`, abort | pass |
| SYCL compile with `-fsycl-targets=spir64,spir64_x86_64` | pass | pass |
| `_chk` symbols in the host binary | `__printf_chk`, `__strncpy_chk`, ... | same |
| llama.cpp SYCL build based on my overlay, without `hardeningDisable` | `Unresolved Symbol <__memcpy_chk>` in `GET_ROWS` | `llama-bench` and `llama-completion` run on both GPUs |

All six `intel-oneapi-toolkit.tests` pass, and `icx -Werror` without `-fsycl` still compiles.

## AI disclosure

I asked Claude Code with Opus 5.5 medium (Anthropic) to fix this in the toolkit stdenv instead of in each package. It found why a plain `-U_FORTIFY_SOURCE` has no effect, implemented the change, wrote the test programs and drafted parts of this description. I found in review that the first version, with `-Xsycl-target-frontend`, broke builds with several `-fsycl-targets`, which led to `-Xarch_device`. I reviewed the diff and the description in full.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/575156
base-commit: 6488ee0bee92450d7df6eb738145069d151d0e63
