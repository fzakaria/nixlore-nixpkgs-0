From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos/fuse: disable by default
Date: Fri, 05 Jun 2026 11:41:47 +0000
Message-ID: <528369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528369
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change disables the fuse module by default and shifts the
obligation to enable it to consumers.

### Maintainer feedback wanted
These are apps that I think require fuse, but I'm pinging maintainers to confirm my thinking.

#### Enabled in modules

- gvfs @NixOS/gnome
- flatpak @getchoo
- appimage
- kubo @Luflosi
- sshfs
- plasma6

#### Enabled in tests
- gocryptfs @prusnak @flokli
  - enabled fuse in the test, maybe you'd want `programs.gocryptfs` instead?
  - dependency removed in https://github.com/NixOS/nixpkgs/pull/527732

#### Open questions
What do we want to do with these?

- borgbackup (https://borgbackup.readthedocs.io/en/stable/usage/mount.html) @dotlambda @Scrumplex
- gcsfs (https://docs.cloud.google.com/storage/docs/cloud-storage-fuse/mount-bucket)
- rclone (https://rclone.org/commands/rclone_mount/) @SuperSandro2000
- restic (https://restic.readthedocs.io/en/latest/050_restore.html) @mbrgm @djds @dotlambda @ryan4yin

#### Things I tested:
- [x] nixosTests.kubo
- [x] nixosTests.locate (mentions `fsType = "fuse.sshfs"`)
- [x] nixosTests.os-prober (mentions unionfs-fuse)
- [x] nixosTests.gitlab.runner (mentions `mount_program = "/usr/bin/fuse-overlayfs"`)
- [x] nixosTests.restic
- [x] nixosTests.borgbackup

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/528369
base-commit: 08e9605869648fd7ec0d0ef248cbadeabd4f1749
