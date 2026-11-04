From: "ksio2124" <ksio2124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ubootRock64{,v2}: avoid initrd overlap with large kernels
Date: Wed, 04 Nov 2026 22:28:47 +0000
Message-ID: <583349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583349
X-GitHub-Login: ksio2124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261104222847.mGB5gkiqibKab00T61p5tfiFDF032P_BXhhhDn81O-o@z>

## Description of changes

Fix the default U-Boot load addresses used by `ubootRock64` and `ubootRock64v2` when a large NixOS kernel overlaps the initrd.

On a ROCK64 v2 with 4 GiB RAM, `ubootRock64v2` 2026.10 and the NixOS image `26.11pre1107793.1d060086d60c` (Linux 6.18.60) failed before Linux started:

```text
Moving Image from 0x2080000 to 0x2200000, end=0x6800000
ERROR: RD image overlaps OS image (OS=2200000..6800000)
```

The packaged source defaults put `ramdisk_addr_r` at `0x06000000`, inside that relocated kernel range. Move the initrd to `0x10000000` (256 MiB) and the FDT to `0x20000000` (512 MiB). Leave the kernel load address, compressed-kernel buffer, and overlay address unchanged. The patch is attached only to the two ROCK64 derivations; other RK3328 packages retain their defaults.

The address pair matches the recorded hardware workaround:

```text
setenv ramdisk_addr_r 0x10000000
setenv fdt_addr_r 0x20000000
boot
```

That workaround reached the NixOS serial login and mounted the SD root filesystem on the 4 GiB board. Both variables were changed together: the initrd move directly addresses the reported overlap, while the need for the FDT move still needs to be isolated. The old environment was not captured; the original addresses above come from the packaged U-Boot source.

### Validation and remaining work

Cross-built both variants on x86_64-linux for aarch64-linux:

```sh
nix build --impure --expr 'let pkgs = import ./. {}; in [ pkgs.pkgsCross.aarch64-multiplatform.ubootRock64 pkgs.pkgsCross.aarch64-multiplatform.ubootRock64v2 ]' --no-link
```

Both builds passed. Verified that each output contains nonempty `idbloader.img`, `u-boot.itb`, and `u-boot-rockchip.bin`, and that each compiled `u-boot.itb` contains the new initrd/FDT environment values and unchanged kernel address, with the old initrd/FDT defaults absent. `git diff --check` passed. These static checks do not replace a hardware boot test.

This is a draft. The manual environment workaround was hardware-tested; the patched bootloader binaries have not been flashed or cold-booted. The 1 GiB/2 GiB models, standard-speed ROCK64 variant, and compressed-kernel boot paths still need runtime validation. Both new load addresses are below 1 GiB, but that alone does not prove the complete layout is valid for every kernel/initrd size.

Existing saved U-Boot environments can override the new compiled defaults. Updating the bootloader alone may not change those environments; update these two variables explicitly when testing rather than indiscriminately resetting unrelated saved settings.

The fix is packaged in nixpkgs, but the underlying issue is the U-Boot default memory layout, not a Linux kernel patch. Broader upstream U-Boot coordination and minimizing the FDT change remain review items.

Automation disclosure: OpenAI Codex (GPT-6) assisted with investigation, the patch, build validation, and this PR text. Human review is required before marking the draft ready.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux (cross-compilation to aarch64-linux)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583349
base-commit: 1a2aaffcc2ed7902649b7f084abe797ea08b4637
