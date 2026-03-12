From: "giardb" <giardb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] onnxruntime: 1.23.2 -> 1.24.3
Date: Thu, 12 Mar 2026 22:28:48 +0000
Message-ID: <499389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499389
X-GitHub-Login: giardb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump `onnxruntime` from 1.23.2 to 1.24.3. See https://github.com/microsoft/onnxruntime/releases/tag/v1.24.3.
- Align bundled deps (`onnx`, `cutlass`, `abseil-cpp`, etc.) with upstream `cmake/deps.txt` for v1.24.3.
- Add a small CMake shim to provide `absl::low_level_hash` as an alias for `absl::hash`, matching the new abseil-cpp LTS layout and fixing the link failure.
- Drop ONNX and onnxruntime patches that are already included upstream and were failing as “Reversed (or previously applied)”.
- Keep existing musl/Alpine patches and Nix-specific bits (CUDA, Python wheel, header install) unchanged.

EDIT: I updated this PR from 1.24.1 to 1.24.3. Both 1.24.2 and 1.24.3 are patch releases for the 1.24 series of ONNX Runtime, so moving directly to 1.24.3 keeps us on the latest stable patch without changing the underlying major/minor version.
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - `nixpkgs-review --package onnxruntime` on `x86_64-linux` built:
    - `onnxruntime`
    - `onnxruntime.debug`
    - `onnxruntime.dev`
    - `onnxruntime.dist`
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Tested Python bindings:
  - `import onnxruntime; onnxruntime.__version__ == "1.24.3"`
  - Loaded `onnxruntime.datasets.mul_1.onnx` and ran inference via `InferenceSession(..., providers=["CPUExecutionProvider"])` on `x = np.ones((3, 2), dtype=np.float32)`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499389
base-commit: ba133a186ec6a3c803120d3a7edc890b29933fe7
