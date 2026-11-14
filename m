From: "fvasquez" <fvasquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/installer: wait for the askpass fallback prompt on the console
Date: Sat, 14 Nov 2026 04:00:04 +0000
Message-ID: <587955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587955
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With clevis-luks-askpass the passphrase prompt appears in parallel with
clevis, before the kernel has finished logging to tty0, so it scrolls off
the screen and the OCR wait (`wait_for_text("Please enter")`) in
`nixosTests.installer.clevisLuksAskpassFallback` times out
(e.g. https://hydra.nixos.org/build/353183767). The prompt is still
pending on tty1; this waits for it on the serial console instead.

Tang is down in this test, so clevis never reaches the reply helper and
this is independent of the `clevisLuksAskpass` failure fixed in #587954.

ZHF: #584347

cc @cotrone (author of #491919) @gaelj (clevis maintainer)

Could someone with triage rights add the `0.kind: ZHF Fixes` label?

AI disclosure: the root-cause investigation, the fix and this description
were produced with Claude Code (Claude Opus 5.5) and reviewed by me.
Verified locally on x86_64-linux: the test fails on master with the OCR
timeout as on Hydra, and passes with only this change applied (≈280s).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/587955
base-commit: 0b9dcd2e9a6d0ce1ddb6c1bc0d31cb9a5e4176e5
