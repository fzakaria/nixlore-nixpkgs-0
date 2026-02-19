From: "cotrone" <cotrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] clevis: build and wrap clevis-luks-askpass and add boot.initrd.clevisLuksAskpass module
Date: Thu, 19 Feb 2026 00:00:35 +0000
Message-ID: <491919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491919
X-GitHub-Login: cotrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed a little in #251903

Package changes to clevis:
  - Patch systemd-reply-password in meson build (nix store path is not in the search paths)
  - Wrap clevis-luks-askpass with runtime PATH dependencies
  - Redirect systemd unit installation to $out

Also adds a NixOS module that enables the upstream clevis-luks-askpass systemd path/service units in initrd. It is an alternative to boot.initrd.clevis for automatically unlocking LUKS devices during boot.

clevis-luks-askpass watches /run/systemd/ask-password/ for systemd password requests and answers the requests using clevis token bindings stored in LUKS headers (set up with `clevis luks bind`). It runs in parallel with the interactive password prompt. If clevis fails to unlock a device the user can still type the passphrase. Unlike boot.initrd.clevis, it loops and retries to unlock. This means devices auto unlock when bringing up a tang server after a machine has already started booting.

The configuration is different than boot.initrd.clevis. There is no per-device NixOS options or separate JWE files. Secrets are stored directly in LUKS headers through `clevis luks bind`. The downside is that this only works with LUKS devices (not ZFS or bcachefs).

There are also two tests added for clevis-luks-askpass. clevisLuksAskpass creates a LUKS encrypted root partition, binds clevis to the LUKS header using SSS (tang + tpm2) through `clevis luks bind`, installs NixOS with `clevisLuksAskpass.enable = true` and `clevisLuksAskpass.useTang = true`, reboots, and verifies the system reaches multi-user.target implying clevis-luks-askpass automatically unlocked the drive. clevisLuksAskpassFallback is similar but the tang server is shut down before reboot to test that the manual password prompt still works. I tried to follow the patterns used in the existing clevis tests.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/491919
base-commit: 855fa6b6e407c7dffd9be3f60c4a7897c8cbf500
