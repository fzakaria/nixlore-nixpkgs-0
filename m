From: "breathe" <breathe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/make-disk-image: make reproducible
Date: Mon, 05 Oct 2026 21:11:24 +0000
Message-ID: <570630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570630
X-GitHub-Login: breathe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What is this

Building a bootable disk image from a NixOS configuration currently produces different bytes on every build, even when the system being packaged is identical. This PR adds a `reproducible` option to `make-disk-image` that produces a byte-identical image whenever the closure being packaged has not changed. `reproducible` is off by default, and with it off, `make-disk-image` behaves exactly as before.

## Details

`make-disk-image` has a `deterministic` mode that fixes identifiers (filesystem and partition UUIDs), but two builds of the same configuration still produce different image files: the filesystems carry build times, allocation order that depends on scheduling, and other state left by the build VM. `reproducible` removes those differences, so a published image can be rebuilt and compared byte for byte.

`reproducible` requires `deterministic` and an ext root filesystem.

## Commits

1. **`nixos/make-disk-image: allow populating ext filesystems with mke2fs -d`**: a new `populateRootWith` parameter. The default, `"cptofs"`, keeps today's behaviour. `"mke2fs"` creates and populates ext2/3/4 in one pass with `mke2fs -d`, which writes from one thread in a fixed order and takes its times from `SOURCE_DATE_EPOCH` (e2fsprogs ≥ 1.47.1). cptofs boots a library kernel that allocates from several threads with the current time and a random directory hash seed. Useful on its own, independently of `reproducible`.
2. **`nixos/make-disk-image: add reproducible option`**: removes each remaining source of variation, as explained in the commit message:
   - **Build VM:** one vCPU (ext4 allocates from per-CPU pools) and fixed Perl and Python hash seeds for the scripts run through nixos-enter.
   - **Root filesystem:** after the VM, reset the times and generation numbers of the inodes it touched, zero freed inodes and free blocks (punching holes, so the image stays sparse), rebuild directories with `e2fsck -fyD`, and recreate the journal.
   - **FAT boot partitions:** rebuild each one with `mkfs.vfat --invariant` and mtools, writing files back in sorted order.
   - **VHD footer:** qemu-img writes a creation time and a random unique ID; both are rewritten (the ID from `rootGPUID`) and the checksum recomputed. `normaliseVhdFooter` is exposed to `postVM` for callers that convert the image themselves.
   - **The image's Nix database:** store paths are registered again in a fixed order with `nix-store --load-db`, with `registrationTime` set to `SOURCE_DATE_EPOCH`. The build fails if the new database differs from the copied one in any path, hash, size, deriver or reference.
3. **`nixos/make-disk-image: document and test reproducible images`**: documentation next to the existing determinism notes, a release note, and `nixosTests.make-disk-image-reproducible`. The test is not a VM test. It builds the same reproducible image (EFI, GRUB, a dynamic VHD) as two separate derivations, requires the two files to be identical, then converts one to raw and runs `fsck.vfat -n` on the ESP and `e2fsck -fn` on the root filesystem.
4. **`nixos/azure-image: add reproducible option`**: `virtualisation.azureImage.reproducible`, off by default. It passes `reproducible` to make-disk-image and gives the fixed-size VHD this module converts in `postVM` a fixed footer.

Tools added to the builder's `PATH` only when needed: mtools and sqlite with `reproducible`; LKL only with `populateRootWith = "cptofs"`.

## Testing

On x86_64-linux with KVM, at `6393fbf6`:

- `nixosTests.make-disk-image-reproducible` passes. Its two independently built VHDs are byte-identical (1,292,168,192 bytes, sha256 `c0cc0ccaa9335905d3323eb08bf4ce77061a53d43cc30dcd572f5ca455100310`), and both filesystems check clean.
- `nixpkgs-review rev HEAD` reports two affected attributes, `nixos-install-tools` and `tests.nixos-functions.nixos-test`, which it skips by default. Both were built separately and succeed.

The commits were written with assistance from Claude Code (Claude Opus 5.5), as each commit's `Assisted-by` trailer says. This PR description was also drafted with Claude Code (Claude Opus 5.5), with review and edits by @breathe.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/570630
base-commit: 0b348c6b5541e8b3ac13db6682447d0bbfc5696d
