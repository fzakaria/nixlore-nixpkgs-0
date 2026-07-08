From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] quartus-prime-lite: Fix crash under Rosetta Linux
Date: Wed, 08 Jul 2026 21:40:58 +0000
Message-ID: <539724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539724
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an excellent [writeup](https://github.com/lambadalambda/quartus-mister/blob/main/README.md) of issues someone else faced with getting Quartus working in an Ubuntu VM; one such problem is that Rosetta (x86 to ARM JIT available on aarch64-linux VMs hosted on a macOS) can't handle the x87 instruction `ffreep` and will stop the process with an illegal instruction trap.
For better or worse, in my usage I have not hit either of the other bugs the writeup describes, so this patch suffices to get Quartus working (the programmer working or not is a moot point because to my knowledge there is no way to passthrough USB to a VM running under Apple's Virtualization.framework, not even USB-IP).

The performance gap between QEMU and Rosetta is wide enough that it's worth the annoyance of problems like this if you're working with Quartus on an Apple device.

#### Why no flag?
This patch could be gated behind a flag, but seeing as this is a semantically equivalent change (in a vendored dependency no less) I don't believe there's any harm in unconditionally enabling this (aside from the additional build-time dependency on Radare2).
Naturally, as far as Nix is concerned it is unknowable whether Quartus will be running under an emulator, so there's nothing in `stdenv` we could query either.

- Built on platform:
  - [x] x86_64-linux (with Rosetta)
  - [ ] aarch64-linux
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
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/539724
base-commit: ab854287506931c40fd8d5ee455c4eef1074db35
