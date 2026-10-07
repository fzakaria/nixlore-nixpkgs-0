From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] linux: generate deterministic module signatures and certificates
Date: Wed, 07 Oct 2026 05:17:12 +0000
Message-ID: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a package for [kmodigest](https://github.com/emilazy/boot-security-tools/tree/main/kmodigest), and use it to provide optional support for deterministic module verification. Best reviewed commit‐by‐commit.

This enables the use of kernel lockdown and module signature enforcement with fully reproducible builds, bridging the gap until the Merkle tree hash‐based module integrity checking work lands upstream in Linux. The scheme used has security equivalent to conventional ECDSA with one ephemeral key per module; see the kmodigest README for much more detail.

This does not enforce module verification by default; it just enables optional support. Adding support for signing full kernel images and wiring this up into NixOS is left to future work.

The added NixOS test is moderately slow to boot, especially on x86‐64 (~20s); this is an artefact of inefficiencies in the test runner’s console handling and the verbose console log level used by default, as the kernel emits one `KERN_NOTICE` log message per built‐in certificate (and hence per available kernel module). Boots with real hardware consoles and the default NixOS log level are not affected by this and the impact on boot speed there is within the milliseconds range. This only affects systems which explicitly choose to rebuild the kernel image with the module certificates anyway, so the effective user impact should be nil. I have a stack of patches to make the test runner use the virtio console which I plan to push out later.

Stacked on top of https://github.com/NixOS/nixpkgs/pull/571141, https://github.com/NixOS/nixpkgs/pull/571142, and https://github.com/NixOS/nixpkgs/pull/571170.

cc @katexochen who blogged about similar keyless ECDSA tricks and might be interested in this work :)

---

This is part of the [end‐to‐end NixOS boot security](https://github.com/NixOS/nixpkgs/issues/549372) project, funded through [NGI Fediversity Fund](https://nlnet.nl/fediversity/), a fund established by [NLnet](https://nlnet.nl/) with financial support from the European Commission’s [Next Generation Internet](https://ngi.eu/) programme.

## Things done

- Built on platform:
  - [x] x86_64-linux (`linux_5_10`, `linux`, `linux_latest`)
  - [x] aarch64-linux (`linux`, `linux_latest`)
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (`kernel-module-verification`, `kernel-module-verification-latest`)
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571181
base-commit: 6517df262a4cd64865db8599100cc97ba2a9a99f
