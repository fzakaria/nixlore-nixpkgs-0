From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Piper TTS: add voice packaging, NixOS modules, and HTTP server support
Date: Mon, 27 Jul 2026 15:40:42 +0000
Message-ID: <546341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546341
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Adds full ecosystem support for `piper-tts` (local neural TTS):

- `g2pw`: new Python package (Chinese Mandarin grapheme-to-phoneme converter), needed for Chinese voice support.
- `piper-tts`:
  - `withFfplay`: puts `ffmpeg` on `PATH` so synthesized audio can be piped straight to `ffplay`.
  - `withZh`: pulls in `g2pw`, `sentence-stream`, `unicode-rbnf`, and `torch` for Chinese phonemization, plus a packaged `g2pw-model` (with its `bert-base-chinese` tokenizer dependency) fetched from HuggingFace.
  - `add-extra-models-flag.patch`: adds `--extra-models-dir` so the g2pW model can be pointed at a prefetched path instead of downloading at runtime.
  - `add-entry-points.patch`: patches upstream `setup.py` to expose `piper-train`, `piper-server`, and `piper-alignment` console scripts (upstream only exposes these via `python3 -m piper.*`), each individually strippable via `withTrain`/`withHTTP`/`withAlignment`.
  - Custom `update-piper-tts.sh` updater that also bumps the `g2pw-model` pins.
- `piperTtsVoices`: packages every voice model from `rhasspy/piper-voices` as its own derivation, generated from `voices.json` with hashes pinned in `file-hashes.json`. Includes `update-piper-voices.sh`, which diffs against HuggingFace's tree API and only re-downloads non-LFS files whose git blob oid actually changed.
- `piper-tts.withVoices`: a wrapper that symlinks a chosen subset of voices into piper's data-dir, and automatically switches to the `withZh` build (wiring up the g2pW model) if any selected voice is Chinese.
- Two new NixOS modules:
  - `programs.piper-tts`: installs piper with a configurable voice set for interactive/terminal use.
  - `services.piper-tts`: runs `piper-server` as a systemd user service, with its own voice set (falling back to `programs.piper-tts.voices` if unset) plus a `defaultVoice` that's always available regardless of `voices`.
- NixOS test now covers both the local CLI (`programs.piper-tts`) and the HTTP server (`services.piper-tts`), synthesizing English and Chinese audio through each and asserting non-trivial output size.

## Blocking
This PR is based on an update PR https://github.com/NixOS/nixpkgs/pull/543342.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/546341
base-commit: 09d54c1100ffa3705786aafcabfdde5db31fff04
