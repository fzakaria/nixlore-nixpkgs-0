From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: fix missing systemd-udev-settle dependency
Date: Tue, 09 Jun 2026 18:23:01 +0000
Message-ID: <529602.c4662740442@nixpkgs.nixlore.dev>
In-Reply-To: <529602@nixpkgs.nixlore.dev>
References: <529602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529602#issuecomment-4662740442
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> otherwise the datasets are mounted without any mount units being generated which misses important dependency chains.

That's true, and it's why legacy mountpoints are kinda my preference for a lot of use cases. But in the vast majority of cases, the fact that `zfs-mount.service` is ordered before `local-fs.target` and services are ordered after `sysinit.target` means that there's no problem.

> The source of that is also not mine or his or our configs but https://github.com/nix-community/disko/blob/24fed06cac83bcc44ac8efbb57cab1a82fa0bedc/lib/types/zfs_fs.nix#L176

The disko stuff there is objectively wrong. You cannot have `zfs-mount.service` and a systemd mount unit handling the same dataset. They race, and you get failures like this one. That has always been the case, and it's luck if it ever worked (admittedly it seems that luck was in people's favor a very large percentage of the time).

> Our own wiki under guides also describes this contractiary to what you explained https://wiki.nixos.org/wiki/ZFS

No, that wiki page has a section saying explicitly the same thing as me:

> ZFS conflicting with systemd
>
> ZFS will manage mounting non-legacy ZFS filesystems, but NixOS tries to manage mounting with systemd. ZFS native mountpoints are not managed as part of the system configuration (but better support hibernation with a separate swap partition). This can lead to conflicts if the ZFS mount service is also enabled for the same datasets.
>
> Disable the mount service with `systemd.services.zfs-mount.enable = false;` or remove the `fileSystems` entries in hardware-configuration.nix. Otherwise, use legacy mountpoints (created with e.g. `zfs create -o mountpoint=legacy`). Mountpoints must be specified with `fileSystems."/mount/point" = {};` or with `nixos-generate-config`.

Though, the wiki also has a part suggesting adding `options = [ "zfsutil" ];`, which is *very unclear* and needs to be better explained. That part is for `mountpoint=none`, which is similar to `mountpoint=legacy`, except that the former needs `zfsutil` and the latter needs the absence of `zfsutil`. I think the wiki suggests this because it suggests `-O mountpoint=none` during pool creation, and doesn't recommend `mountpoint=/path` in the steps that follow.

> Or do we have a systemd generator in the meantime which takes care of that and now maybe duplicated mount units exist?

> I'd forgotten about it, but there's an open PR around the zfs generator: https://github.com/NixOS/nixpkgs/pull/517731

The generator that ZFS ships is a little tricky for basically the same reasons. It uses a cache file that must be populated when systemd generators run (i.e. before any units start, i.e. populated simply by the root FS being mounted), and it takes on a role very similar to `zfs-mount.service`, in that it will produce mount units that you don't want conflicting with NixOS's `fileSystems` / `systemd-fstab-generator`. But unlike `zfs-mount.service`, its behavior isn't based on the pool state, but rather on that cache file state. If datasets have been changed offline, they may cause boot failures with the generator that `zfs-mount.service` wouldn't have.

That isn't to say the generator is a bad idea. I only mean that the nature of how it works is similar to `zfs-mount.service` since they both require you not to manage those mounts with something else like `fileSystems`. The benefit of the mount generator is that, as @SuperSandro2000 pointed out, `zfs-mount.service` causes unit orderings against mountpoints not to be respected.
