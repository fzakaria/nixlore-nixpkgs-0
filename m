From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pam: guard all cross-module dependencies
Date: Tue, 07 Apr 2026 20:56:39 +0000
Message-ID: <507727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507727
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pam.nix directly reads config from over a dozen external modules in option defaults and PAM rule generation. Use 'or false' for boolean reads and optionalAttrs to make it independent of other modules during evaluation.

See https://github.com/NixOS/nixpkgs/pull/507695 and https://github.com/NixOS/nixpkgs/pull/507695 for similar changes in other modules.

There were just enough of them for pam.nix that I thought splitting them into a dedicated PR might make reviewing and merging in chunks easier. No behavior change when referenced modules are loaded is intended.

(see https://github.com/NixOS/nixpkgs/pull/507740)
---

Guarded reads: services.{fprintd,howdy,kanidm,sssd,intune,homed, xscreensaver,xserver}, users.{ldap,mysql}, security.{apparmor,krb5}, security.pam.{oath,mount}, programs.i3lock, boot.isContainer, console.enable.

Package references in modulePath (kanidm, fprintd, howdy, zfs) are not wrapped. They sit inside list entries whose 'enable' field is either:

- 'config.services.kanidm.unix.enable or false' — false when the external module isn't loaded, so the rule is filtered out before modulePath is evaluated, or
- 'cfg.fprintAuth' / 'cfg.howdy.enable' / 'cfg.zfs' — PAM-local options that default to false, so users who don't opt in never reach the external package reference.

In both cases, PAM filters the list by '.enable' before evaluating '.modulePath', so package attribute access is short-circuited when the relevant service module isn't loaded.

The boot.zfs.enabled assertion is guarded by a logical implication ('security.pam.zfs.enable -> boot.zfs.enabled') which short-circuits when the PAM-local pam.zfs.enable is false.

## Things done

- Built on platform:
  - [X] x86_64-linux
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
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/507727
base-commit: 911e567ddab4fea15bddeeb9aa6fe952914b5613
