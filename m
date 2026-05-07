From: "kj" <kj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs: support zfs-mount-generator
Date: Thu, 07 May 2026 15:34:25 +0000
Message-ID: <517731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517731
X-GitHub-Login: kj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been experimenting with zfs-mount-generator (which generates properly ordered systemd mount units for ZFS datasets) and NixOS and I had to make a few small changes to get it to work. In particular there were some packages missing from the `PATH` passed to zedlet scripts (for example the history state script which updates the dataset list cache file required diffutils), and the path for systemd generators was wrong (seems to be a typo).

I also had to symlink the `history_event-zfs-list-cacher.sh` zedlet under `/etc/zfs/zed.d`, but it looks like that's already the default in unstable (I'm on 25.11).

## Using zfs-mount-generator

For anyone interested, with these changes it was enough to follow the instructions in [zfs-mount-generator(8)](https://openzfs.github.io/openzfs-docs/man/master/8/zfs-mount-generator.8.html#EXAMPLES) to create the initial cache file for my pool. You can also do this during installation, after mounting everything by running a variation of the command from the zedlet (here, my ZFS pool is `zroot`):
```sh
cache_dir=/mnt/etc/zfs/zfs-list.cache
cache=$cache_dir/zroot
props="name,mountpoint,canmount,atime,relatime,devices,exec,readonly,setuid\
,nbmand,encroot,keylocation\
,org.openzfs.systemd:requires,org.openzfs.systemd:requires-mounts-for\
,org.openzfs.systemd:before,org.openzfs.systemd:after\
,org.openzfs.systemd:wanted-by,org.openzfs.systemd:required-by\
,org.openzfs.systemd:nofail,org.openzfs.systemd:ignore"
mkdir -p $cache_dir
zfs list -H -t filesystem -o $props -r zroot | sed 's|/mnt||g' >$cache
```
-this just avoids relying on ZED to create the initial cache file (as it won't be running during installation), but if you've already got a system set up then the official instructions are fine.

You can then remove all ZFS filesystems from `fileSystems` in `hardware-configuration.nix` except for `/` and `/nix` (if you have them) and systemd will automatically mount any of your datasets with `canmount=on` just like `zfs-mount.service` would, but without the potential race conditions on `/var/log`, etc.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/517731
base-commit: e4ba97d1df1ab0f2fd5780ff4c475eb7f489b421
