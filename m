From: "stfl" <stfl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ffmpeg: add glslc to nativeBuildInputs for Vulkan components
Date: Fri, 02 Oct 2026 10:51:35 +0000
Message-ID: <569396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569396
X-GitHub-Login: stfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Since FFmpeg 8.1, `configure` enables `spirv_compiler` only when `glslc` is on `PATH` (`check_glslc`). nixpkgs passes `libshaderc` as a library but never provides `glslc`, so configure silently drops every component that depends on it:

| FFmpeg | Dropped without `glslc` |
|---|---|
| 8.1 | `scale_vulkan`, `avgblur_vulkan` and `bwdif_vulkan` filters; FFV1, ProRes, ProRes RAW and DPX Vulkan hwaccels |
| 9.0 | the above, plus the APV Vulkan hwaccel and nearly every other Vulkan filter (`overlay`, `transpose`, `flip`, `blend`, `xfade`, `nlmeans`, …) |
```diff
     ++ optionals (lib.versionAtLeast version "6") [ texinfo ]
+    ++ optionals (withVulkan && lib.versionAtLeast version "8.1") [ shaderc.bin ]
     ++ optionals withCudaNVCC [ cuda_nvcc ];
```
FFmpeg ≤ 8.0 has no `glslc` check and is unaffected; Darwin is unaffected (`withVulkan` is off there).

Real-world impact: Jellyfin's AMD VA-API + Vulkan HDR tone-mapping path requires `scale_vulkan`. With `jellyfin-ffmpeg` (built from `ffmpeg_8-full`) lacking it, Jellyfin falls back to ROCm OpenCL, and every HDR transcode fails on hosts without an OpenCL runtime (`init_hw_device opencl … No such device`).

## Evidence

Built on x86_64-linux with this commit applied on top of a cached base, since `staging` is uncached: `master` b90a8f17a9b6 for the headless variants, `nixos-unstable` c59305bab206 for `ffmpeg_8-full`. Filters counted with `ffmpeg -hide_banner -filters | grep -c '_vulkan '`:

| Variant | Vulkan filters before | after | `scale_vulkan` before → after |
|---|---|---|---|
| `ffmpeg_8-headless` (8.1.2) | 0 | 2 | ✗ → ✗ (also needs libshaderc, off in headless) |
| `ffmpeg_9-headless` (9.0.1) | 0 | 18 | ✗ → ✓ |
| `ffmpeg_8-full` (8.1.2) | 14 | 17 (+`scale`, `avgblur`, `bwdif`) | ✗ → ✓ |

Vulkan hwaccels on `ffmpeg_8-full`, from `ffmpeg -h decoder=<name>`:
```diff
-ffv1        (no hardware devices)
-prores      (no hardware devices)
-prores_raw  (no hardware devices)
-dpx         (no hardware devices)
+ffv1        Supported hardware devices: vulkan
+prores      Supported hardware devices: vulkan
+prores_raw  Supported hardware devices: vulkan
+dpx         Supported hardware devices: vulkan
```
`ffmpeg` (a `testsrc2` → libx264 encode) and `ffprobe -version` run normally.

Downstream check: `jellyfin-ffmpeg` 8.1.2-5 with the same `shaderc.bin` added (as an `overrideAttrs` on nixos-unstable c59305b) gains `scale_vulkan`; Jellyfin 12.1 then selects its Vulkan path (`-init_hw_device vulkan=vk@dr`, `libplacebo … tonemapping=bt.2390`) and transcodes a 2160p HEVC HDR10 remux to 1080p SDR H.264 via VA-API on an AMD Barcelo iGPU at 2.9× realtime.

Evaluation: `shaderc` appears in `nativeBuildInputs` of `ffmpeg_8`, `ffmpeg_8-headless`, `ffmpeg_8-full`, `ffmpeg_9`, `ffmpeg-full` and `jellyfin-ffmpeg`, and not in `ffmpeg_6`, `ffmpeg_7-full` or aarch64-darwin `ffmpeg_8`. Cross (`crossSystem = "aarch64-linux"`) resolves it to the x86_64-linux (build platform) shaderc.

## Merge Danger

**Door:** two-way

Revert is a one-line removal.

**Blast Radius:** mass-rebuild

Every Vulkan-enabled ffmpeg ≥ 8.1 and all its dependents rebuild, hence `staging`. Builds gain previously missing filters/hwaccels; nothing is removed. Runtime closure is unchanged (`glslc` is build-time only).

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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

**AI disclosure:** the root-cause investigation, the change, the commit message and this description were produced with Claude Code (Claude Opus 5.5); the commit carries an `Assisted-by:` trailer. Opened as a draft pending my own review; I will mark it ready once I have reviewed it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569396
base-commit: 755d5672ecebca2bdad82be5c0a6e516f0ec31e1
