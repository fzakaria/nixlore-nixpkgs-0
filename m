From: "seirl" <seirl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] subsai: init at 1.6.2-unstable-2026-04-20
Date: Wed, 11 Nov 2026 18:56:10 +0000
Message-ID: <586862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586862
X-GitHub-Login: seirl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages [`subsai`](https://github.com/absadiki/subsai), a CLI tool for generating, translating, and auto-synchronizing subtitles powered by OpenAI's Whisper and its variants (`faster-whisper`, `whisperX`, `openai-whisper`, `whisper-timestamped`, Hugging Face `transformers`, and OpenAI-compatible APIs).

This is packaged as a CLI application without the optional Streamlit Web UI (which relies on the archived `streamlit-player` package) and without the unpackaged optional `pywhispercpp` and `stable-ts` backends. Upstream does not tag releases, so this tracks `main` (`1.6.2-unstable-2026-04-20`).

Supporting changes included in this PR:
- `ffsubsync`: moved to `python3Packages.ffsubsync` (preserving the top-level `ffsubsync` package via `toPythonApplication`) so
`subsai` can import it as a Python module.
- `python3Packages.dl-translate`: init at `0.3.1` (https://github.com/xhluca/dl-translate).
- `python3Packages.whisper-timestamped`: init at `1.15.9` (https://github.com/linto-ai/whisper-timestamped).

*(Packaging and PR summary assisted by Antigravity CLI (Gemini 4 Carbon).)*

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586862
base-commit: 0dbee7a3238207e2007b3a3f4acad84a5368e9f8
