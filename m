From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libguestfs: switch to fuse3 and unbreak
Date: Fri, 30 Oct 2026 16:01:32 +0000
Message-ID: <581034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581034
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libguestfs is marked broken because it requires FUSE 2. Apply Debian's corrected 1:1.56.2-5 FUSE 3 compatibility patch through `fetchpatch`, depend on `fuse3`, and remove the broken marker. Switch `guestunmount` to `fusermount3` so unmounting also works without FUSE 2 installed.

Upstream migration discussion: https://github.com/libguestfs/libguestfs/issues/227

Debian patch: https://salsa.debian.org/libvirt-team/libguestfs/-/blob/debian/1%251.56.2-5/debian/patches/Add-FUSE-3-support.patch

openSUSE also carries a different downstream FUSE 3 patch: https://build.opensuse.org/package/show/openSUSE:Factory/libguestfs

Built with `nix-build -A libguestfs --no-out-link` on x86_64-linux. Runtime-tested against a checksum-verified Debian 13 genericcloud amd64 qcow2 image, using the packaged libguestfs appliance and the direct/KVM backend:

- Read-only and read/write `guestmount`, including default daemonized mode and PID-file cleanup.
- File reads/writes, directory listings, stat, truncate, chmod/chown, timestamps, extended attributes, symlinks, hard links, rename, and removal.
- Read-only write rejection and persistence after unmount/remount, with writes confined to a disposable qcow2 overlay.
- `guestfish mount-local` / `mount-local-run`, the `umount-local` API, and recovery after a failed mount.
- Repeated with a controlled `PATH` excluding `fusermount`; all unmounts used `fusermount3`. The runtime closure contains FUSE 3 and no FUSE 2.

## Attribution

Assisted-by: Codex:GPT-6

Codex assisted with the packaging changes, commit and PR text, and temporary Python runtime-test scripts.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/581034
base-commit: 873b9c3bdaca4431c5397f3c739569360a1b89f8
