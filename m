From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fcitx5-vinput: init at 2.4.2
Date: Wed, 21 Oct 2026 12:18:22 +0000
Message-ID: <576811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576811
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `fcitx5-vinput`: a voice input addon for Fcitx5 with local (sherpa-onnx) and cloud ASR,
built from source. Homepage: https://github.com/fcitx5-vinput/fcitx5-vinput

Notes on the packaging:

- Local ASR can be turned off with `enableLocalAsr = false`, which builds the `-lite` variant
  without onnxruntime and sherpa-onnx; `pname` and `meta.description` follow the variant.
- The lite build is also exposed as the `fcitx5-vinput-lite` attribute so Hydra builds and caches it.
- `VINPUT_RUNTIME_MODE=system`: the default `bundled` mode copies the sherpa-onnx and
  onnxruntime libraries that CMake finds in the store into `$out/lib/fcitx5-vinput` and points
  the daemon `INSTALL_RPATH` at that directory. Linking against the store copies keeps them
  shared and installs nothing.
- `VINPUT_FETCH_CLI11` and `VINPUT_FETCH_NLOHMANN_JSON` are off: both come from nixpkgs, and
  letting upstream fetch them would need the network at build time.
- The command provider shells out to python3 and dlopens libopus; the Qt hook does not wrap
  those binaries, so they are wrapped in `postFixup`.

Linux only (`meta.platforms = lib.platforms.linux`): it is an Fcitx5 addon and depends on
pipewire and the Qt plugin layout.

Disclosure: prepared with CodeBuddy Code 2.171.0 (model auto/hy4-preview); reviewed before
submission. The commit carries the matching `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

`nixpkgs-review` built this on both Linux platforms with `VINPUT_RUNTIME_MODE=system`: the
daemon's RPATH points at the store `sherpa-onnx`, `autoPatchelfHook` reports nothing
unsatisfied, and nothing from the store is copied into the output. The addon was exercised at
runtime as well. Nothing else is ticked: no `passthru.tests` or NixOS test exists for it yet.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576811
base-commit: b29df482d521a3a52cb3d2eae1180bab2c5fe35b
