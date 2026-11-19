From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] nixos/amazon-image: optional erofs Nix store and ESP size
Date: Thu, 19 Nov 2026 04:40:09 +0000
Message-ID: <590219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590219
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes the commits of #590246, which should be merged first. The last 10 commits are new:

- nixos/amazon-image: add amazonImage.store
- nixos/amazon-image: add amazonImage.storeCompression
- nixos/amazon-image: add amazonImage.espSize
- nixos/amazon-init: skip Nix user data when the system can't rebuild
- nixos/amazon-image: leave the boot loader installer out of read-only images
- nixos/amazon-image: check the kernel's erofs compression options
- nixos/amazon-image: document image-info.json's partitions
- nixos/amazon-image: register hybrid images with any boot mode
- nixos/amazon-image: map the architecture to RegisterImage's names
- nixos/tests/ec2-image: add a perlless erofs variant

Changes:

- The new `amazonImage.store` option can put the Nix store on a compressed erofs partition. `"erofs"` makes it read-only, and `"erofs-overlay"` adds a writable overlay on the root file system so Nix and `nixos-rebuild` work as usual. The default, `"root"`, keeps today's layout.
- `amazonImage.storeCompression` picks zstd or lz4hc, defaulting to zstd when the kernel supports it. `amazonImage.espSize` sets the ESP size, 1 GiB by default.
- Read-only images leave out the boot loader installer, and amazon-init skips Nix user data on systems that can't rebuild.
- `image-info.json` records the store layout and the ESP, store and root partitions.
- A `uefi-preferred` image can be registered with `amazonImage.registerImage.BootMode` set to `uefi` or `legacy-bios`.

With `store = "erofs"` and `espSize = "256M"`, the x86_64 raw image is 0.85 GiB instead of 3.88 GiB.

#590319 and #590320 together remove python3 from the image. With both on top of this PR, an image with `store = "erofs"` and `nix.enable = false` goes from 1022.8 MiB to 887.7 MiB.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/590219
base-commit: f9049db6bf22140acbba6eb6cff398f8c4a941b0
