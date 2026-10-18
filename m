From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openvino: enable oneDNN for GPU
Date: Sun, 18 Oct 2026 15:35:57 +0000
Message-ID: <575642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575642
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable `ENABLE_ONEDNN_FOR_GPU` so the Intel GPU plugin can use oneDNN kernels. With the option forced off, Immich's `buffalo_l` face-recognition model fails to compile on Intel Arc with `[GPU] No layout format available for fullyconnected ... f16`, for every precision setting tried, while the CPU device works.

Upstream [declares this option](https://github.com/openvinotoolkit/openvino/blob/2026.4.0/cmake/features.cmake#L38-L54) and normally enables it when the GPU plugin is enabled. Upstream's [GPU plugin platform guard](https://github.com/openvinotoolkit/openvino/blob/2026.4.0/cmake/features.cmake#L30-L36) and [oneDNN target-architecture mapping](https://github.com/openvinotoolkit/openvino/blob/2026.4.0/src/plugins/intel_gpu/thirdparty/CMakeLists.txt#L21-L30) also include AArch64, so the option is enabled unconditionally, as suggested in review.

### Validation

- `nix-build -A openvino` passed on x86_64-linux with the Nix daemon sandbox enabled. The build log confirms `ENABLE_ONEDNN_FOR_GPU = TRUE`, `DNNL_TARGET_ARCH: X64`, and compilation of the GPU oneDNN implementations, including fully-connected layers.
- Kept `disallowedRequisites = [ stdenv.cc.cc ];`. The build passed its requisite checks; a separate recursive closure inspection across all four outputs found 178 store paths and no reference to the full GCC package. Runtime compiler libraries remain allowed.
- `nixfmt --check pkgs/by-name/op/openvino/package.nix` passed.
- The x86_64-linux derivation is unchanged by the switch from `stdenv.hostPlatform.isx86_64` to `true`, so the x86_64 results above still apply.
- `nix-build -A openvino` passed on aarch64-linux (Podman Linux VM on Apple silicon, sandbox disabled). The build log confirms `ENABLE_ONEDNN_FOR_GPU = TRUE` and `DNNL_TARGET_ARCH: AARCH64`, `disallowedRequisites` passed, and `libopenvino_intel_gpu_plugin.so` contains the oneDNN fully-connected implementation.
- The local `openvino.lib` closure increased by 24,245,944 bytes (about 23.12 MiB). No comparative build-time measurement was made.
- Runtime GPU validation was done on x86_64 Intel Arc A-series through equivalent overrides on an older nixpkgs revision, with **Immich machine learning 3.3.3, OpenVINO 2026.4.0, ONNX Runtime 1.27.1 and ocl-icd 2.3.5**. With oneDNN enabled, all tested face-recognition model precision variants compiled; 24 image CLIP and 24 face-recognition requests succeeded, and DRM fdinfo showed increasing GPU compute time. This is not a runtime test of this exact master-based build. The runtime setup also included the separate Immich library-loading fix in #575639.
- A full `nixpkgs-review` build was **not completed**. Its evaluation identified **256 affected x86_64-linux package attributes**, including Firefox and LibreOffice; the full review was stopped rather than rebuilding that set locally. Downstream builds, including ONNX Runtime and Immich with this OpenVINO change, are left to CI. No aarch64 runtime test was performed.

This change was prepared with oh-my-pi (openai-codex/gpt-6.1-sol, anthropic/claude-opus-5-5).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
[NixOS tests]: https://nixos.org/manual/nixos/unstable/#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/575642
base-commit: 984d56b619bedd9c243190c5d42663a391140a01
