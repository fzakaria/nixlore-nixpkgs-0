From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: skip overlay fileSystems
Date: Wed, 18 Nov 2026 16:48:57 +0000
Message-ID: <589994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589994
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #588860.

`nixos-generate-config` emits `fileSystems."<path>" = { device = "none"; fsType = "overlay"; };` for every overlay mount on the host. Container runtimes create these mounts all the time (e.g. under `/var/lib/docker/rootfs/overlayfs/*`), and they are not recreatable at boot — so a hardware-configuration saved from a running host with these mounts makes the host unbootable on a later rebuild.

The fix skips overlay mounts the same way fuse/fuseblk mounts are handled: warn to stderr and skip.

## Verification

On a host with several overlay mounts (e.g. under `/lib/modules/...`, `/usr/lib/wsl/lib`, `/mnt/wslg/doc`), the patched `.pl` source was run with the same replacements the NixOS build applies, against the host's `/proc/self/mountinfo`:

Before:
```
fileSystems."/lib/modules/..." = { device = "none";  fsType = "overlay"; };
fileSystems."/usr/lib/wsl/lib" = { device = "none";  fsType = "overlay"; };
fileSystems."/mnt/wslg/doc"     = { device = "none";  fsType = "overlay"; };
```
After:
```
warning: don't know how to emit ‘fileSystem’ option for overlay filesystem ‘/lib/modules/...’
warning: don't know how to emit ‘fileSystem’ option for overlay filesystem ‘/usr/lib/wsl/lib’
warning: don't know how to emit ‘fileSystem’ option for overlay filesystem ‘/mnt/wslg/doc’
(output contains zero overlay fileSystems entries)
```
Other mount types (ext4, tmpfs, 9p, bind) are unaffected.

Limitation: not run through a full `nixos-rebuild switch` on a machine using these mounts; verification is at the `.pl` level with the same substitution the NixOS build performs.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (patched `.pl` verified against `/proc/self/mountinfo` on a live host)
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests]. (nixos-generate-config drives no NixOS test)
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

Assisted-by: OpenCode (Inkling 2 Small Free) — summary drafted with assistance, reviewed by @shahzadp.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589994
base-commit: 89b33ed31423947bfdd25b8ae6aa4037863cc86d
