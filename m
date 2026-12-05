From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zoom-us: wire libva, libice, and NixOS OpenCL ICDs on Linux
Date: Sat, 05 Dec 2026 08:57:55 +0000
Message-ID: <597853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597853
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wire three missing Linux GPU/graphics runtime pieces into `zoom-us`'s `buildFHSEnv`:

- Add `pkgs.libva` to `linuxGetDependencies` so Zoom's bundled CEF (`ZoomWebviewHost` / `cef/libcef.so`) can `dlopen` `libva.so.2` and `libva-drm.so.2` for VA-API video decode/encode, matching `chromium`, `firefox`, `discord`, and `steam`.
- Add `pkgs.libice` to `linuxGetDependencies` alongside existing `pkgs.libsm` to satisfy `/opt/zoom/libdvf.so`'s direct `DT_NEEDED libICE.so.6`.
- Export `OCL_ICD_VENDORS=/run/opengl-driver/etc/OpenCL/vendors` in the FHS `profile` as a fallback when neither `OCL_ICD_VENDORS` nor `OPENCL_VENDOR_PATH` is set and `/etc/OpenCL/vendors` is not supplied by `targetPkgs`, so Zoom's bundled `libOpenCL.so.1` (used by `libcml.so` / `libclDNN64.so`) discovers NixOS OpenCL ICDs without masking or conflicting with `targetPkgs`.

### Verification (`x86_64-linux`, Zoom `7.2.5.6661`)

- **Before (stock `master` FHS):**
  - `dlopen("libva.so.2")` and `dlopen("libva-drm.so.2")` fail (`No such file or directory`).
  - `dlopen("/opt/zoom/libdvf.so")` in a clean process fails (`libICE.so.6: cannot open shared object file: No such file or directory`).
  - `/opt/zoom/libOpenCL.so.1` (`clGetPlatformIDs`) only scans `/etc/OpenCL/vendors` (`ENOENT`).
- **After (patched FHS):**
  - `dlopen("/opt/zoom/libdvf.so")` succeeds in a clean process.
  - `dlopen("libva.so.2")` + `dlopen("libva-drm.so.2")` + `vaGetDisplayDRM` + `vaInitialize` succeeds (`rc=0`, VA-API 1.24, Mesa `radeonsi` on AMD RX 7900 XTX) with `LIBVA_DRIVER_NAME` and `LIBVA_DRIVERS_PATH` unset.
  - Under `bwrap` + `strace`, the FHS `profile` fallback routes `/opt/zoom/libOpenCL.so.1` to `/run/opengl-driver/etc/OpenCL/vendors` when present, preserves `targetPkgs`-supplied `/etc/OpenCL/vendors`, handles read-only `/etc/OpenCL` without a `vendors/` subdirectory cleanly, and preserves explicit (including empty) `OCL_ICD_VENDORS` and `OPENCL_VENDOR_PATH` overrides.
  - `nixfmt --check`, `nix eval` (`x86_64-linux`, `aarch64-darwin`, `zoom-us.passthru.tests.nixos-module`), and `./ci/nixpkgs-vet.sh master` all pass.

Note: Zoom's native meeting FFmpeg (`libavcodec.so.61` / `libavutil.so.59`) is compiled upstream with `--disable-hwaccels --disable-vaapi --disable-vulkan`, so this PR does not claim to enable hardware video decode/encode for native meetings—only CEF VA-API loader availability, `libdvf.so` loading, and NixOS OpenCL ICD discovery.

Reviewed with sol-loop: 3 rounds plus a narrow confirmation with openai-codex/gpt-6.2-sol (high/xhigh) and openai-codex/gpt-6.2-astra (xhigh). Reviewer verdict: approved at 7b6a6dbccfc.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597853
base-commit: 81aaf405385a4a2b475fa9983647adf5e057f87b
