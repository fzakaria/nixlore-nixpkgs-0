From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/testing: Override kernel target for VM tests on 64-bit POWER
Date: Wed, 01 Oct 2025 14:37:07 +0000
Message-ID: <447751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447751
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For VM tests on 64-bit POWER, we tell QEMU to emulate a PowerNV machine:

https://github.com/NixOS/nixpkgs/blob/53253907100a809583c0344bba5743abc45a64b7/nixos/lib/qemu-common.nix#L38-L39

QEMU's PowerNV emulation enforces a maximum kernel image size of 128MiB:

https://gitlab.com/qemu-project/qemu/-/blob/9b16edec6e9a483469c789475b2065d26b52db35/hw/ppc/pnv.c#L73

For 64-bit POWER (currently LE, but I'm working on adding BE), we build an uncompressed kernel:

https://github.com/NixOS/nixpkgs/blob/53253907100a809583c0344bba5743abc45a64b7/lib/systems/platforms.nix#L25-L30

AFAIU (from searching online, because I don't think this affects me & my machine), this is because certain ways of booting on hardware can't handle compressed kernels, so we default to the most compatible method.

But for VM testing, we'll need a compressed kernel due to this size limitation. So we need to override `stdenv.hostPlatform.linux-kernel.target` somewhere, to affect the kernel that will be used for the VM test…

Completely untested. Still testing & tinkering with just getting *a* kernel booted in *a* VM test, just looking for a place that *might* be appropriate for such a hack.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447751
base-commit: 53253907100a809583c0344bba5743abc45a64b7
