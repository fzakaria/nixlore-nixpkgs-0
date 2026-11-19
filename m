From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] nixos/amazon-image: boot read-only images from a UKI and add dm-verity
Date: Thu, 19 Nov 2026 06:34:52 +0000
Message-ID: <590244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590244
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes the commits of #590219 and #590246, which should be merged first. The last 3 commits are new.

- With `amazonImage.store = "erofs"`, UEFI firmware boots a unified kernel image directly, without a boot loader. This also applies to hybrid images, `ec2.bootMode = "uefi-preferred"`.
- Hybrid images still boot legacy BIOS with Limine, from the same kernel, initrd and command line as the unified kernel image.
- `image-info.json` records which boot loader each boot mode uses, in `boot_loaders`.
- The new `amazonImage.verity` option protects that read-only store with dm-verity. The store's root hash is on the unified kernel image's command line. It requires `ec2.bootMode = "uefi"`.

Limine reads the disk in 32 KiB chunks when the firmware reports no `OptimalTransferLengthGranularity`. That is about 2,500 reads for the kernel and initrd, against about 120 when the firmware loads a unified kernel image. EC2 loads snapshot blocks lazily, so on first boot this costs 9 to 10 s of loader time. On g6e and inf2 instances, Limine took 9.4 to 9.8 s, and systemd-boot 2.6 s.

This doesn't use `image.repart.verityStore`, which protects a `/usr` partition and passes `usrhash=`. Here the store stays at `/nix/store` and `boot.initrd.nix-store-veritysetup` mounts it.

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
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/590244
base-commit: f9049db6bf22140acbba6eb6cff398f8c4a941b0
