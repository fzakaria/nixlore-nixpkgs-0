From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sherpa-onnx: 1.13.3 -> 1.13.8, add offline recognition passthru test
Date: Sun, 04 Oct 2026 10:13:27 +0000
Message-ID: <570113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570113
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `sherpa-onnx` from 1.13.3 to [1.13.8](https://github.com/k2-fsa/sherpa-onnx/releases/tag/v1.13.8). The release adds Intel NPU support through OpenVINO and includes upstream ASR fixes. The CMake dependency archives for espeak-ng, piper-phonemize, and OpenFST are updated to the revisions referenced by v1.13.8 so the build remains sandboxed. Add `ryan4yin` as a package maintainer.

Built with sandboxing on x86_64-linux using `nix build -L .#sherpa-onnx --no-link`; all 38 CTest tests passed. The `passthru.tests.offlineRecognition` test also passed: it runs the installed offline recognizer against an upstream yesno TDNN model and checks the recognized text. Its model, token, and WAV fixtures total 164.6 KB and are fetched from [a commit-pinned Hugging Face revision](https://huggingface.co/csukuangfj/sherpa-onnx-tdnn-yesno/commit/93a6f1d8f477397fc607a6cb151bff7a68c28589), with a fixed hash for each file. The test uses the same yesno scenario as [upstream's offline CTC test](https://github.com/k2-fsa/sherpa-onnx/blob/v1.13.8/.github/scripts/test-offline-ctc.sh) and verifies the expected transcript shown in [the upstream model documentation](https://k2-fsa.github.io/sherpa/onnx/pretrained_models/offline-ctc/yesno/).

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Automation disclosure: Prepared with assistance from OpenAI Codex (GPT-6). The package diff and build results were reviewed before submission.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/570113
base-commit: fde8680b3186f211f2c4ba715998edc37b45f481
