From: "Tenshock" <Tenshock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add python audio deps from source
Date: Sat, 25 Jul 2026 23:34:31 +0000
Message-ID: <545786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545786
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds three Python audio and machine-learning packages required by `nvbroadcast` in future PR https://github.com/NixOS/nixpkgs/pull/538136:

- [`audiolab`](https://github.com/pengzhendong/audiolab) 0.5.2: audio-processing helpers built on SoundFile and PyAV.
- [`pyrnnoise`](https://github.com/pengzhendong/pyrnnoise) 0.4.5: Python bindings for RNNoise. The native RNNoise library is compiled from source with CMake.
- [`mediapipe`](https://github.com/google-ai-edge/mediapipe) 1.0.1: on-device machine-learning pipelines. A Python wheel containing the native MediaPipe library is built from source with Bazel, linked against nixpkgs OpenCV, and built with the EGL/OpenGL ES GPU path enabled.

All three packages are built from source instead of consuming PyPI wheels containing prebuilt native code. MediaPipe's bundled prebuilt library is explicitly removed before building.

Validated with Python 3.13 on `x86_64-linux`:

- Built `python313Packages.audiolab`.
- Built `python313Packages.pyrnnoise`.
- Built `python313Packages.mediapipe`.
- Passed each package's `pythonImportsCheck`.
- Passed a fresh offline MediaPipe Bazel build containing 3,697 build actions.
- Passed `nixpkgs-vet`.
- Passed `git diff --check`.

## Automation disclosure

This contribution and PR description were prepared with assistance from OpenAI Codex using GPT-5. All generated package expressions and reviewer-facing text must be reviewed by the contributor before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/545786
base-commit: a5a084092ee9fc8453c13851c99cead68b10982a
