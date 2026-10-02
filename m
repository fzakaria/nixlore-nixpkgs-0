From: "gruvery-systems" <gruvery-systems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/limine: add stable current-system entry
Date: Fri, 02 Oct 2026 00:45:46 +0000
Message-ID: <569250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569250
X-GitHub-Login: gruvery-systems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #443031.

Add a stable top-level `NixOS` entry rendered from the current system passed to
the Limine bootloader installer. Existing numbered generation entries remain
available in their profile groups.

This makes the default entry represent the current system even for named
profiles. It also lets `remember_last_entry: yes` remember the logical `NixOS`
entry rather than a specific numbered generation across rebuilds.

The stable entry reuses the existing bootspec rendering, kernel/initrd handling,
checksums, and Secure Boot path. Rendered payloads are cached by toplevel so
that initrd-secret generation is not run twice.

Automation/AI disclosure: I used OpenAI Codex (GPT-5) for assistance with
research, implementation, and test design. I reviewed the change, ran the
tests below, and personally tested the behavior on hardware.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality on physical x86_64 UEFI hardware with Secure Boot:
  - selected stable `NixOS` at generation 138, built generation 139, and verified
    the stable entry booted generation 139;
  - verified generation 139 remained in the normal profile generation list;
  - verified historical generation 133 still booted while generation 135 was the
    current/default profile;
  - verified the Windows 11 dual-boot entry still boots with Secure Boot enabled.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/569250
base-commit: 9bce7e3aac84af7dbb3c235f86119e77e5b66db7
