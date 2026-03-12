From: "nullcopy" <nullcopy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/luksroot: improve Yubikey LUKS reliability
Date: Thu, 12 Mar 2026 18:20:46 +0000
Message-ID: <499335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499335
X-GitHub-Login: nullcopy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR makes two changes to improve reliability of Yubikey-based LUKS unlocking:
1. Remove salt rotation after each boot
    The rotation feature was intended to mitigate USB snooping attacks, but is fundamentally flawed: an attacker who can observe one challenge-response can equally observe the next. Meanwhile, rotation introduced serious problems:
    - Race condition between luksChangeKey and writing new salt could brick the system on crash
    - Backup Yubikeys were impossible since using either key invalidated the other
2. Add inline salt option (`yubikey.salt`)
  Allows embedding the salt directly in configuration.nix rather than reading it from external storage (typically the vfat EFI partition). This prevents vfat corruption from bricking the system.

When `salt` is set, the salt is baked into the initramfs at build time and no storage mount is needed. Existing configurations using `storage.*` options continue to work unchanged.

Removed options:
- boot.initrd.luks.devices.<name>.yubikey.saltLength
- boot.initrd.luks.devices.<name>.yubikey.iterationStep

New options:
- boot.initrd.luks.devices.<name>.yubikey.salt
- boot.initrd.luks.devices.<name>.yubikey.iterations

Resolves https://github.com/NixOS/nixpkgs/issues/499289, https://github.com/NixOS/nixpkgs/issues/210329, and https://github.com/NixOS/nixpkgs/issues/141786 by disabling salt rotation
Resolves https://github.com/NixOS/nixpkgs/issues/135462 by making salt an inline parameter

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499335
base-commit: 4cae1b7d09491c263445c33fe3b96a8283a90588
