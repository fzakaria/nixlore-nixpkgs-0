From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] immich-machine-learning: fix OpenVINO GPU session loading
Date: Sun, 18 Oct 2026 15:30:47 +0000
Message-ID: <575639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575639
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`immich_ml/sessions/ort.py:_intel_gpu` loads the OpenVINO C API from `onnxruntime/capi/libopenvino_c.so`, a location provided by the upstream ONNX Runtime wheel but not by the nixpkgs package. The first Intel GPU CLIP request therefore fails with `OSError` before inference. The same function also loads the bare soname `libOpenCL.so.1`.

Substitute both library names with the store paths from `openvino` and `ocl-icd`, matching the dependencies used by ONNX Runtime. Both substitutions use `--replace-fail` so an upstream source change cannot silently undo the fix.

### Validation

- `nix-build -A immich-machine-learning` passed on x86_64-linux with the Nix daemon sandbox enabled. Its pytest suite reported **177 passed, 4 skipped**.
- `nixpkgs-review rev HEAD` against the branch's upstream/master base passed: **1 affected package, 1 built** (`immich-machine-learning`).
- Confirmed the installed Python source contains both store paths and the output directly references both library packages.
- Runtime GPU validation was done on x86_64 Intel Arc A-series through equivalent overrides on an older nixpkgs revision, with **Immich machine learning 3.3.3, OpenVINO 2026.4.0, ONNX Runtime 1.27.1 and ocl-icd 2.3.5**. OpenVINO GPU.0 sessions loaded; 24 image CLIP requests returned 512-dimensional embeddings, and DRM fdinfo showed increasing GPU compute time. This is not a runtime test of this exact master-based build.
- The runtime setup also enabled OpenVINO's oneDNN GPU kernels, which is a separate packaging fix needed by the face recognition model.
- The `passthru.tests.immich` NixOS VM test was not run: its dry-run required 220 additional derivations and about 1.42 GiB of downloads. Other platforms were not tested.

This change was prepared with oh-my-pi (openai-codex/gpt-6.1-sol).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575639
base-commit: ded87f8cfc7cb9873bab59fec64413b120cbf777
