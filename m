From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/zfs: make removeLinuxDRM expose crypto API and NEON symbols
Date: Wed, 04 Nov 2026 21:37:29 +0000
Message-ID: <583329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583329
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been working on a patch series for ZFS to allow taking advantage of useful kernel symbols if the kernel is patched to expose these to non-GPL modules. These include:
- A [kernel crypto API backend](https://github.com/openzfs/zfs/pull/19194) that unlocks accelerated crypto on ARM hardware as well as any Linux-supported dedicated crypto accelerator on all architectures.
- A [SIMD implementation based on the kernel neon symbols](https://github.com/openzfs/zfs/pull/19546) that unlocks SIMD on ARM.

Both of these have been merged to master and will be part of the upcoming ZFS 2.5.0 release. They have yielded massive (orders of magnitude) performance improvements on my ARM machine.

## Things done

In order to make these improvements accessible to users, this PR makes `boot.zfs.removeLinuxDRM` unlock the symbols needed to let these backends work.

To get ahead of any license concerns: the GPL permits anyone to modify Linux and its conditions only restrict distribution, so the CDDL/GPL incompatibility only concerns distributing a combined work. Since `removeLinuxDRM` defaults to false and no Hydra job enables it, no distribution ever happens and no license restrictions apply. Furthermore, I don't think that a ZFS module built against such a kernel would even be a combined work at all, for two reasons:
1. The NEON symbols were exported to non-GPL modules (and used by ZFS) on arm64 until Linux 6.2. On 32-bit ARM the equivalent interface is still exported with EXPORT_SYMBOL today. Calling the same interface cannot plausibly create a combined work on one architecture and not the other.
2. Linux exposes the crypto transforms unlocked by this patch to any user-space program through `AF_ALG`. This is strong evidence that the kernel treats them as a public API rather than an internal implementation detail (which is what `EXPORT_SYMBOL_GPL` is theoretically supposed to signal).

I've tested this on my ARM machine against ZFS master.

AI disclosure: an LLM was used for some mechanical programming (in particular, to write the `removeLinuxDRMPatch` patch generation script). I fully understand and take responsibility for this code, and I wrote all comments.

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [X] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583329
base-commit: 934d4e1ee8e599698bac8d64a140744a1083277d
