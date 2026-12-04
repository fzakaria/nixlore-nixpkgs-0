From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cameractrls: fix snd_seq_client_info struct layout
Date: Fri, 04 Dec 2026 17:41:35 +0000
Message-ID: <597586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597586
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports upstream commit [`a09a3ea80276ee4c8d8e52eed82518433f7f9a16`](https://github.com/soyersoyer/cameractrls/commit/a09a3ea80276ee4c8d8e52eed82518433f7f9a16) from `soyersoyer/cameractrls` (fixes soyersoyer/cameractrls#99; no release tag has been cut since `v0.6.10`, see soyersoyer/cameractrls#110).

### Problem
`cameraptzmidi.py` omitted the 32-byte `event_filter` field from its `ctypes.Structure` definition of `snd_seq_client_info` (156 bytes allocated vs. 188 bytes returned by `alsa-lib`'s `snd_seq_client_info_sizeof()`). On Python 3.14 with `alsa-lib` 1.2.16.1, `cameraptzmidi -l` crashes with `SIGSEGV` (exit code 139).

### Verification
- **Before (stock `master` `60b0e9b47256`)**: `cameraptzmidi -l` crashed with `SIGSEGV` (exit `139`) on Python 3.14.10; `ctypes.sizeof(snd_seq_client_info)` = `156` vs `snd_seq_client_info_sizeof()` = `188`.
- **After**:
  - `nix-build -A cameractrls`, `-A cameractrls.tests.cameractrls-gtk3`, and `-A cameractrls.tests.cameractrls-gtk4` all build cleanly on `x86_64-linux` (patch applies cleanly to `cameraptzmidi.py`).
  - `cameraptzmidi -l` exits cleanly with code `2` (`ERROR:root:Couldn't find hw devices`, no segfault) across all three variants.
  - `ctypes.sizeof(snd_seq_client_info) == 188 == snd_seq_client_info_sizeof()`.
  - `nixfmt --check` and `./ci/nixpkgs-vet.sh master` pass.

### AI / Automation Disclosure
Prepared and verified with AI coding assistance (Gemini 4 Neon orchestrator) under maintainer oversight.
Reviewed with sol-loop: 1 round with openai-codex/gpt-6.2-sol on high and 1 round with openai-codex/gpt-6.2-astra on xhigh. Reviewer verdict: approved at d910a0b1d4c2.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin (unsupported: `meta.platforms = lib.platforms.linux`)
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597586
base-commit: 60b0e9b47256a75be59276a980d97f222abafe73
