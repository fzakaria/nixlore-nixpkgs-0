From: "dmadisetti" <dmadisetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/stage-1: failed to boot system with zfs root
Date: Fri, 12 Jun 2026 21:43:55 +0000
Message-ID: <457782.c4695684109@nixpkgs.nixlore.dev>
In-Reply-To: <457782@nixpkgs.nixlore.dev>
References: <457782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457782#issuecomment-4695684109
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit the zfs boot issue and have only got around to fixing it locally.
The general fix / upstream change isn't _that_ bad.

I don't think the fix should be config driven, the correct option depends on the dataset's `mountpoint` property, but fstab generation can't see runtime pool state. Also, `zfsutil` on a legacy dataset is refused, which is why static advice keeps half-working in this thread.

Thoughts:

Wrap the initrd `mount.zfs` (`nixos/modules/tasks/filesystems/zfs.nix`, the `extraBin` entry from #414391) in a small shim that queries `zfs get -H -o value mountpoint <dataset>` (noticed the pool is already imported before sysroot mount units run) and injects or strips `-o zfsutil` to match [the check in `mount_zfs.c`](https://github.com/openzfs/zfs/blob/7f7d4934cbc37ef96f5007a21c3b7d7a8f69193d/cmd/mount_zfs.c#L309-L330). Fixes both native and legacy datasets, no user config changes.

Follow up with changing `nixos-generate-config` to emit `options = [ "zfsutil" ]` for zfs filesystems on native-mountpoint datasets, plus a release-notes entry so generated configs stop encoding the trap.

---

@chetgurevitch @ElvishJerricco would you take a PR shaped like this, or is there a layer you'd prefer?
Happy to write it, including a `nixos/tests/zfs.nix` native-mountpoint-root scenario that reproduces this issue.
