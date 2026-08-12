From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifont: stop propagating the bin output to out
Date: Wed, 12 Aug 2026 07:06:42 +0000
Message-ID: <551378.c5263473591@nixpkgs.nixlore.dev>
In-Reply-To: <551378@nixpkgs.nixlore.dev>
References: <551378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551378#issuecomment-5263473591
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551378`
Commit: `d6404c82809e0ff42b72de72d4f40dd128dd7044`

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- nixosTests.simple-vm
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 9 packages built:

- calamares
- calamares-nixos
- console-setup
- grub2 (grub2_light)
- grub2_efi
- os-prober
- timeshift
- unifont
- woeusb-ng

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.simple-vm

  :white_check_mark: 19 packages built:

- calamares
- calamares-nixos
- console-setup
- grub2 (grub2_light)
- grub2_efi
- grub2_ieee1275
- grub2_pvgrub_image
- grub2_pvhgrub_image
- grub2_xen
- grub2_xen_pvh
- os-prober
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- timeshift
- unifont
- woeusb
- woeusb-ng

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- darwin.linux-builder

  :white_check_mark: 2 packages built:

- console-setup
- unifont

nixpkgs-review run in github actions, aarch64-linux tests failure are due to:
```
       Reason: missing system features
       Required features: {kvm, nixos-test}
       Available features: {benchmark, big-parallel, nixos-test, uid-range}
```
aarch64-darwin `darwin.linux-builder` failure is due to:
```
       Reason: platform mismatch
       Required system: 'aarch64-linux'
       Current system: 'aarch64-darwin'
```
