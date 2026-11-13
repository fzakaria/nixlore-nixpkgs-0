From: "davidvornholt" <davidvornholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] udisks: use exfatprogs for exFAT tools
Date: Fri, 13 Nov 2026 14:01:04 +0000
Message-ID: <587692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587692
X-GitHub-Login: davidvornholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Setting the label of an exFAT filesystem through udisks fails on NixOS, for example from a udisks client such as GNOME Disks:

```
Cannot change exfat filesystem label on /dev/sda1: executable tune.exfat not found
```

udisks 2.11 handles exFAT through libblockdev 3, whose exFAT plugin runs `mkfs.exfat`, `fsck.exfat` and `tune.exfat` ([exfat.c](https://github.com/storaged-project/libblockdev/blob/3.5.0/src/plugins/fs/exfat.c)). The udisks package puts the FUSE-based `exfat` package on udisksd's `PATH`, and that package has no `tune.exfat`. This PR switches udisks to `exfatprogs`, which provides all three. I checked the options libblockdev passes (`mkfs.exfat -n`, `tune.exfat -L`, `-I` and `-v`, `fsck.exfat -n`) against exfatprogs 1.4.4.

Mounting doesn't change: libmount looks for mount helpers such as `mount.exfat` in its configured helper directories, not in udisksd's `PATH`, so the FUSE `mount.exfat` on that `PATH` was never used.

One side effect: `Filesystem.Check` on a damaged exFAT filesystem now fails with an error instead of returning `false`. exfatprogs' `fsck.exfat -n` exits with 4 when it finds errors, the FUSE one exited with 1, and libblockdev only treats exit code 1 as "not clean" ([exfat.c](https://github.com/storaged-project/libblockdev/blob/3.5.0/src/plugins/fs/exfat.c#L184-L198)). The damage is still reported, only as an error. Every distribution that ships exfatprogs has the same behavior, and I've sent a fix to libblockdev in https://github.com/storaged-project/libblockdev/pull/1226.

The second commit extends `nixosTests.udisks2` to format a loop device as exFAT and relabel it. The test fails on master with the error above and passes with the first commit.

The same bug exists on `release-26.05`, so this may be worth backporting.

I used Claude Code (Claude Opus 5.5) to investigate, write and test this change and this description, and reviewed both myself.

I reviewed this first in my fork, in https://github.com/davidvornholt/nixpkgs/pull/1. Since then I've rebased it onto current master, where the test derivation is unchanged, and corrected the commit message's sentence about mounting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/587692
base-commit: 3bd4c9803b41b8e3aa52e8721e28e3930cb1244f
