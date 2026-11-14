From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aider-chat: fix runtime crash with litellm 1.108.0
Date: Sat, 14 Nov 2026 01:14:00 +0000
Message-ID: <587923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587923
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`litellm` 1.108.0 added `CallerCredentialAuthenticationError`, `CallerCredentialRateLimitError`, and `MalformedRequestFieldError`, and re-exported Pydantic's `ValidationError`. `aider-chat`'s `LiteLLMExceptions._load()` raises `ValueError` at runtime whenever `litellm` exposes an unhandled exception class (upstream: Aider-AI/aider#5945), which hits `aider/models.py` (`simple_send_with_retries`) and `aider/coders/base_coder.py` during normal sessions.

#587598 mistook the resulting 24 pytest unit test failures for network tests and added them to `disabledTests`, masking the runtime crash. This updates `add-litellm-exceptions.patch` for `litellm` 1.108.0, re-enables those 24 unit tests (`460 passed, 1 skipped, 14 deselected` on Linux; `456 passed, 1 skipped, 18 deselected` on Darwin), and removes three duplicate entries in `disabledTests`.

Built and tested with `nixpkgs-review` on this head ([GitHub runners](https://github.com/kleinbem/nixpkgs-review-gha/actions/runs/43637928451)): all 6 `aider-chat*` packages pass on x86_64-linux and aarch64-darwin, and 4/6 pass on aarch64-linux (`aider-chat-with-help` and `aider-chat-full` hit an unrelated `python3Packages.torchaudio` abort on `master`).

Assisted by Antigravity (Gemini 4 Carbon): diagnosed the `LiteLLMExceptions` failure, updated the patch, and verified the test suite and binary across Linux and macOS.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587923
base-commit: f5e5053491e9337ff52ca04b6b0ff9070de60870
