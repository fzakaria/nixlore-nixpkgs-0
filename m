From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] guestfs-tools: 1.52.3 -> 1.54.0, add nix+9p based variant
Date: Mon, 06 Apr 2026 20:26:18 +0000
Message-ID: <507367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507367
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

guestfs-tools is currently disabled on Hydra (`hydraPlatforms = []`) because it depends on `libguestfs-with-appliance`, which pulls in a ~4 GiB pre-built appliance image. This PR introduces a lightweight Nix-built appliance that uses virtio-9p to mount the host's `/nix/store` into the VM at runtime, keeping the appliance small. This also avoids filling the Nix store with large rootfs image copies every time any of the appliance's constituent packages change.

### Changes to existing packages

#### libguestfs: 1.56.2 -> 1.58.1
- Add `libselinux` to `buildInputs` (required for >= 1.58; without it the OCaml daemon's C stubs conflict with fallback stubs at link time)
- Add `init` and `udev` outputs exposing the appliance init script and udev rules
- Add `extraWrapArgs` attr for composable wrapper customization by downstream overrides without double-wrapping

#### guestfs-tools: 1.52.3 -> 1.54.0
- Wrap all `virt-*` binaries with `qemu` in PATH (fixes pre-existing bug where `libguestfs` could not find `qemu-img` at runtime when invoked through guestfs-tools binaries)
- Add `json-c` dependency (new in 1.54)
- Patch `app2_spare1 -> app2_class` for libguestfs 1.58 API compatibility ([upstream issue](https://github.com/libguestfs/guestfs-tools/issues/28))
- Add `extraWrapArgs` attr matching libguestfs

### New packages

- libguestfs-appliance-nix: A Nix-built VM appliance for libguestfs. Instead of baking a full root filesystem, it creates a minimal ext2 image (~1 MB) containing only FHS symlinks into `/nix/store`. At runtime, the host's store is mounted into the VM via virtio-9p. Includes a patched supermin init that mounts the 9p share before chroot.
- libguestfs-with-appliance-nix: libguestfs configured with the 9p-backed appliance. Patched to pass a `-virtfs` share to QEMU when `LIBGUESTFS_NIX_9P` is set.
- guestfs-tools-nix: guestfs-tools built against the Nix appliance.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/507367
base-commit: 158ba33d86dc850781500a8c2ac5720e0a4bfd72
