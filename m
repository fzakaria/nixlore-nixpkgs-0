From: "olegsnc" <olegsnc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] extBuilder bootSize param
Date: Wed, 19 Aug 2026 18:29:05 +0000
Message-ID: <554398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554398
X-GitHub-Login: olegsnc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-ZFS Amazon image hardcodes 256M default for the boot partition. On EFI images the ESP holds kernels and initrds, so a few NixOS generations spanning distinct kernels overflow 256M, after which bootloader installation fails on long-lived instances.

This PR adds `amazonImage.bootSize` (int, MB, default 256 — the resulting image is unchanged unless the option is set), mirroring the existing `virtualisation.azureImage.bootSize`. The ZFS variant keeps its 1000 MB floor.

Also included:
- `nixos/tests/ec2`: quote udev rule values.  `udevadm verify` rejects the unquoted pairs, failing the image build for both ec2 tests (separate commit, standalone fix).
- `nixos/tests/ec2-image`: build the test image with a non-default `bootSize = 512` and assert the resulting ESP size.

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/554398
base-commit: e1d19d0d3073c0bcae2bd701480da4dd5efc0023
