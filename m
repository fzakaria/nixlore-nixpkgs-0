From: "motiejus" <motiejus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/iso-image: add isoImage.grubExtraEntries
Date: Tue, 08 Dec 2026 19:29:15 +0000
Message-ID: <599545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599545
X-GitHub-Login: motiejus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extra EFI GRUB menu entries, like `boot.loader.grub.extraEntries`. I would like to use it to chainload an EFI binary added via `isoImage.contents`.

The implementation is artisanal, the test was written by an LLM.
```
$ nix-build -A nixosTests.boot.uefiCdrom
<...>
[84.64s] machine: (finished: must succeed: nix store verify --no-trust -r --option experimental-features nix-command /run/current-system, in 49
.75 seconds)
[84.64s] subtest: Check the extra GRUB entry in the ISO's grub.cfg
[84.64s] machine: must succeed: cat /iso/EFI/BOOT/grub.cfg
[84.68s] machine: (finished: must succeed: cat /iso/EFI/BOOT/grub.cfg, in 0.04 seconds)
[84.68s] (finished: subtest: Check the extra GRUB entry in the ISO's grub.cfg, in 0.04 seconds)
<...>
[90.23s] machine: (finished: waiting for the VM to power off, in 1.85 seconds)
[90.23s] (finished: run the VM test script, in 90.23 seconds)
[90.23s] test script finished in 90.23s
[90.23s] cleanup
[90.23s] (finished: cleanup, in 0.00 seconds)
/nix/store/6c1w49brdlcgapsk4xz487sfly6g5fpn--test-run-boot-uefi-cdrom
```
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599545
base-commit: 94a883d2d3b41dc25bb05fd78f1de06416795640
