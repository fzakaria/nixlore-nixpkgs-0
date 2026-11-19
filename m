From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/15] nixos/amazon-image: grow the root partition with systemd-repart
Date: Thu, 19 Nov 2026 10:12:45 +0000
Message-ID: <590320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590320
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes the commits of #590246, #590219 and #590244, which should be merged first. The last 2 commits are new.

Amazon images built with `nixos/maintainers/scripts/ec2/amazon-image.nix` grow the root partition with systemd-repart in the initrd instead of growpart after boot. `fileSystems."/".autoResize` still grows the file system. Root grows on first boot and after the EBS volume grows.

- `boot.initrd.systemd.repart.enable = false;` brings back growpart, as the README says.
- growpart also stays on if initrd systemd-repart has no `systemd.repart.partitions.root`. NixOS refuses growpart alongside systemd-repart, so that configuration fails to evaluate instead of leaving root at its built size.
- Systems that only import `virtualisation/amazon-image.nix`, such as instances rebuilt from the image's `configuration.nix`, keep growpart.

growpart comes from cloud-utils, whose output also ships the Python `ec2metadata`. On the read-only erofs image without Nix from #590219, the only other Python user is amazon-ec2-utils' `ebsnvme-id`, which #590319 replaces. With both PRs on top of #590219, that image goes from 1022.8 MiB to 887.7 MiB without Python. On master's default image this drops cloud-utils and saves 1 MiB, and Python stays for nixos-rebuild-ng and others.

On aarch64, the image build runs systemd-repart with `--architecture=arm64`, which gives root the root-arm64 type, and `Type=root` in an aarch64 initrd means the same type. Without an aarch64 machine, I built a disk with `--architecture=arm64` and ran aarch64 systemd-repart 262 on it under qemu-aarch64 with this definition. It grew the root partition and left the ESP alone. I haven't booted it on Graviton.

Tests:

- Every `ec2-image` variant checks that systemd-repart grew root in the initrd to the end of the disk, that growpart is gone, and that every other partition keeps its start, size, type, UUID and label.
- The new `nixosTests.ec2-image-resize` grows the disk, reboots and checks that root grew again.
- The new `nixosTests.ec2-image-root-growth` checks which tool grows root by default, when opted out, for `virtualisation/amazon-image.nix` alone, and when initrd systemd-repart has no root definition.
- `ec2-image`, `ec2-image-systemd-boot`, `ec2-image-resize` and `ec2-nixops` pass. On top of #590219, `ec2-image-erofs`, `ec2-image-erofs-esp-256m-bios`, `ec2-image-erofs-overlay` and `ec2-image-erofs-nonix` pass, store partition included.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590320
base-commit: f9049db6bf22140acbba6eb6cff398f8c4a941b0
