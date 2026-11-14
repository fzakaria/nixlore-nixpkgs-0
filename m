From: "fvasquez" <fvasquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tests/pam-file-contents: drop yescrypt from expected chfn rules
Date: Sat, 14 Nov 2026 01:02:31 +0000
Message-ID: <587918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587918
X-GitHub-Login: fvasquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos/pam stopped passing `yescrypt` to pam_unix in #541548, but the
expected-lines list in `nixos/tests/pam/test_chfn.py` was never updated,
so `nixosTests.pam-file-contents` has failed on Hydra since
(e.g. https://hydra.nixos.org/build/353087678).

ZHF: #584347

Could someone with triage rights add the `0.kind: ZHF Fixes` label?

AI disclosure: the root-cause investigation, the fix and this description
were produced with Claude Code (Claude Opus 5.5) and reviewed by me. The
test was verified locally: `nix-build -A nixosTests.pam-file-contents`
fails on master with the same "Missing lines … yescrypt" assertion as
Hydra, and passes with this change.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/587918
base-commit: 4b887dffeba2f4d550b29d28733c9cab356d4e56
