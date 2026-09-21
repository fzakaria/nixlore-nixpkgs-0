From: "KanagawaMarcos" <KanagawaMarcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] emgucv: init at 4.13.0, uvtools: init at 7.0.3
Date: Mon, 21 Sep 2026 17:27:04 +0000
Message-ID: <565611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565611
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [UVtools](https://github.com/sn4k3/UVtools) 7.0.0, an analysis, calibration, repair and conversion toolbox for MSLA/DLP resin 3D printer files. It reads and writes 32 slicer formats (`.sl1`, `.ctb`, `.photon`, `.pwmx`, `.goo`, `.cxdlp`, …), detects islands, overhangs, resin traps and suction cups, and converts between printer formats.

It also adds `emgucv`, which builds `libcvextern.so` — the native half of the [Emgu CV](https://github.com/emgucv/emgucv) OpenCV wrapper that `UVtools.Core` depends on — from source, so no prebuilt native code is carried.

Two executables are installed:

| Executable | |
| --- | --- |
| `UVtools` | Avalonia GUI, `meta.mainProgram` |
| `UVtoolsCmd` | command line interface |

It was previously requested in #295517, which the issue-cleanup bot closed as `NOT_PLANNED` when Nixpkgs stopped accepting package-request issues — not a rejection on merit. Thanks to `@niteria` and `@thefenriswolf`, who posted [a `buildDotnetModule` draft](https://gist.github.com/niteria/441f8cb49bfb651d305e2a1823c0f568) and [an AppImage wrapper](https://gist.github.com/thefenriswolf/f171a7eb8d69403f5ed8b20b2dc12f66) in that issue; this PR builds from source and follows the former's approach to the native library.

### Notes for reviewers

A few things in this expression are not obvious, so here is the reasoning:

- **`libcvextern.so` is built from source by the new `emgucv` package.** `UVtools.Core` uses Emgu.CV, whose native half exports its own P/Invoke surface rather than plain OpenCV symbols, so it cannot be swapped for the `opencv` package — and Emgu CV builds OpenCV inside its own tree (the root `CMakeLists.txt` pulls the `opencv` submodule in with `ADD_SUBDIRECTORY`, and `Emgu.CV.Extern` links against the targets it defines), so `opencv` cannot be substituted for it either. `emgucv` therefore fetches emgucv `4.13.0` plus the `opencv` submodule revision that tag records, and configures the same *mini* profile upstream publishes as the `Emgu.CV.runtime.mini.*` NuGet packages (`platforms/ubuntu/24.04/cmake_configure mini`): OpenCV linked statically, no tesseract or freetype, and `dnn`, `features2d`, `flann`, `gapi`, `ml`, `photo` and `video` left out. It departs from that profile twice, both times away from vendored code: the image codecs come from Nixpkgs rather than OpenCV's bundled copies, and `libgeotiff` is the Nixpkgs one instead of the 2010-era fork of 1.4.0 that emgucv carries, which no longer compiles with GCC 14+. Upstream's `tests/cvextern_test` runs as the check phase. It is a separate top-level package rather than a file next to `uvtools` because it is a general-purpose library that any Emgu.CV consumer can use — no other package in Nixpkgs does yet, which is why `uvtools` ships in the same PR as its first dependent. `passthru.updateScript` moves the version and the pinned `opencv` revision together; leaving them to drift would be the same stale-native-library problem in a new disguise.

- **`uvtools` drops both prebuilt sources of that library,** `build/platforms/*/libcvextern.so` and the `Emgu.CV.runtime.mini.{windows,ubuntu-24.04-x64,macos}` package references, which removes six prebuilt-binary entries from `deps.json`. The output contains exactly one `libcvextern.so`, the one built here, so `meta.sourceProvenance` is no longer needed. This is also what fixes the aarch64-linux build: the vendored `linux-arm64` blob needs `libz.so.1` and cannot find it during `checkPhase`, because `autoPatchelfHook` only runs in `postFixup`. Worth noting too that the vendored copy was stale — `Emgu.CV` 4.13.0.5924 declares `cveBackgroundSubtractorApply1`/`Apply2`, `cveEstimateTranslation2D`, `cveFindTransformECCWithMask` and `cvePhaseCorrelateIterative`, none of which it exports.

- **`libGL` and `dbus` are in `runtimeDeps` and cannot be dropped.** Neither shows up in the build log: the package builds and the window even opens without them. The v7 GPU-accelerated 3D viewer dlopens `libGL.so.1`/`libEGL.so.1`, and Avalonia's FreeDesktop integration dlopens `libdbus-1.so.3`. Both were found by tracing the loader with `LD_DEBUG=libs` and confirmed to resolve afterwards. Conversely `glew`, which the other Avalonia packages carry, is never requested here and is not included.

- **`emgucv` patches out upstream's host-distribution detection.** `cmake/modules/CheckPlatform.cmake` probes which distribution the *builder* runs, via `cmake_host_system_information(... DISTRIB_ID)` with fallbacks to `lsb_release` and `uname -a`. On an Ubuntu or RHEL host that sets `IS_UBUNTU`/`IS_RHEL`, which turns the deliberately absent .NET SDK into a `FATAL_ERROR` at `CMakeLists.txt:256` and also changes the output directory, since `CheckTargetArch.cmake` derives `TARGET_ARCH_NAME` from the same variables. The result would depend on the builder rather than on the inputs, so the detection is disabled. For the same reason the check and install phases locate the build artifacts by name: with the detection neutralised, `libcvextern.so` still lands in `libs/` on x86_64 but in `libs/arm64/` on aarch64.

- **`uvtools` refuses to build if the two Emgu CV pins drift apart.** `libcvextern.so` and the managed `Emgu.CV` assembly have to come from the same release, and the managed side is pinned in upstream's `.csproj` while the native side is the `emgucv` package. A mismatch would not fail the build; it would surface as a missing P/Invoke entry point at runtime, on whichever code path happened to need it — exactly the failure the vendored binary already had. `postPatch` checks the two against each other and fails loudly instead.

- **`versionCheckProgram` points at `UVtoolsCmd`.** `meta.mainProgram` is the GUI, which needs a display, so the version check uses the CLI instead.

- **No extra NuGet feed is configured.** Upstream's `nuget.config` lists an Avalonia nightly feed and the UI depends on a nightly `SukiUI` build, but every package resolves from nuget.org, so `deps.json` is plain.

- **`meta.platforms` is limited to `x86_64-linux` and `aarch64-linux`,** the Linux architectures upstream supports. `emgucv` itself is left at `platforms.linux`.

- **The upstream test suite is enabled.** Beyond being good practice, it is the cheapest real check on the native library: the PCB-exposure, Gerber, voxel-mesh and SL1 round-trip tests all go through OpenCV. 117 tests, all passing in the sandbox.

### Runtime testing

Beyond the build, both binaries were exercised on x86_64-linux to check that the native library actually works, since a broken native library would pass the build and only fail on opening a file:

- `UVtoolsCmd --version` / `--core-version` report 7.0.0
- `UVtoolsCmd print-issues` on upstream's `UVtools_demo_file.sl1s` with every detector enabled — decodes all layers and reports 12 suction cups with volumes and bounding boxes, so contour analysis ran rather than failing open
- `UVtoolsCmd convert … Chitubox` produces a `.ctb`, which reopens with `print-properties` and shows a coherent header, print parameters and resin metadata
- `UVtoolsCmd convert … Image` writes the layer stack out as `.png`, `.tif`, `.jp2` and `.bmp`, exercising the image codecs now linked from Nixpkgs
- the GUI opens the demo file, navigates layers, and renders the 3D preview
- the desktop entry passes `desktop-file-validate`, and the icon resolves once installed into a profile

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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

### Automation/AI disclosure

Per the [automation/AI policy], disclosed separately from the commits: both expressions were written with Claude Code (claude-opus-5), which is also recorded as an `Assisted-by:` trailer on every commit. This PR description and the review replies were written with the same tool. I reviewed every line, built the packages, and carried out the runtime testing described above myself.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/565611
base-commit: 50886b406b6732b2ba8d29cd1c450dbee13e6ff2
