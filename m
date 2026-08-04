From: "jackboykin" <jackboykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg_9{,-headless,-full}: init at 9.0
Date: Tue, 04 Aug 2026 21:00:48 +0000
Message-ID: <549291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549291
X-GitHub-Login: jackboykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FFmpeg 9.0 was tagged upstream on 2026-08-03. This adds `ffmpeg_9{,-headless,-full}`
alongside the existing majors. The `ffmpeg` alias stays on `ffmpeg_8`; moving it is
left for a later staging PR.

**Removed configure options.** 9.0 drops six external-library options. Three of
them we pass:

| option | configure on 9.0 | handling |
| --- | --- | --- |
| `libcelt` | hard error, even as `--disable-` | flag gated to < 9.0 |
| `libshaderc` | hard error, even as `--disable-` | flag gated to < 9.0, successor below |
| `libnpp` | accepted but warns: "removed and enabling it does nothing" | default gated to < 9.0 — otherwise `ffmpeg_9-full` with `cudaSupport` keeps pulling 420 MB of `cudaPackages.libnpp` for nothing |

The other three (`libglslang`, `omx`, `omx-rpi`) were never passed here. An
assert keeps explicit overrides of all three gated options from silently doing
nothing.

**Vulkan shaders are now compiled at build time** by a `glslc` binary instead of
runtime libshaderc. If configure can't run one, it silently disables
`spirv_compiler` and drops everything built from those shaders — all 18
`*_vulkan` filters plus the `ffv1_vulkan` and `prores_ks_vulkan` encoders. The
build still succeeds and configure has no flag to require the feature, so the
loss goes unnoticed. So:

- a new `withSpirvCompiler` option (following `withVulkan`) passes `--glslc=`
  explicitly from `buildPackages.shaderc`, instead of relying on the `$PATH`
  probe
- the store path is scrubbed from `config.h`, as already done for `--nvcc=`
- `postConfigure` fails the build if the Vulkan components didn't survive
  configure; pointing `--glslc=` at a nonexistent binary confirms the guard
  fires

Since shaderc is now build-time only, the Vulkan components land in every
variant at no runtime cost (on 8.x, `withShaderc` was `withFullDeps`-only
because it was a runtime dependency):

|  | vulkan filters | `lib` closure |
| --- | --- | --- |
| `ffmpeg_8` | 0 | 318.1 MB |
| `ffmpeg_9` | 18 | 319.2 MB |
| `ffmpeg_8-full` | 14 | 1562.8 MB |
| `ffmpeg_9-full` | 18 | 1563.4 MB |

`spirv-headers` joins `buildInputs` for 9.x (swscale's SPIR-V backend, warns if
missing); it leaves no runtime reference.

**ONNX Runtime** is the only new external library in 9.0, a DNN backend. Wired
as `withOnnxruntime`, default `false` like `withTensorflow`. Enabling it builds
and exposes the `onnx` backend on `dnn_processing`, at +197 MB `lib` closure.

**`__structuredAttrs` is enabled for 9.x** (required for new packages,
[NPV-166]); versions < 9.0 leave it unset so their drvs don't change. All three
variants build and pass FATE under it.

**FATE runs again on 9.x**, including `-full`: `doCheck` is only disabled by
`withShaderc` (#477464), which 9.x never has. 2892 tests pass in `ffmpeg_9` and
`-headless`, 2896 in `-full`.

**No rebuilds:** the drvs of `ffmpeg_{4,6,7,8}` and the unversioned aliases are
identical to master's.

[NPV-166]: https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166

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
  - [x] Package update: when the change is major or breaking.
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

Diff and PR text written with Claude Code (Claude Fable 5), reviewed by me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/549291
base-commit: 266bfbbe1512c1eb671ae9ec8ae85a5a25039a0b
