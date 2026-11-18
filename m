From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Wed, 18 Nov 2026 19:13:17 +0000
Message-ID: <495581.rc4619421528@nixpkgs.nixlore.dev>
In-Reply-To: <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r4619421528
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -358,19 +362,18 @@ in
> [...]
> -          boot because it cannot import the root pool, you should boot with the
> -          `zfs_force=1` option as a kernel parameter (e.g. by manually
> -          editing the kernel params in grub during boot). You should only need to do this
> -          once.
> +          If NixOS fails to boot because it cannot import the root pool, you should boot
> +          with the `zfs_force=1` option as a kernel parameter (e.g. by manually
> +          editing the kernel params via your bootloader).
> +          You should only need to do this after unclean shutdowns.

@ThinkChaos This sentence sounds problematic.

It highly recommend keeping this option disabled; at the same time in the next sentence says “unclean shutdowns” may make your server unbootable.

Does "unclean shutdowns" also include power loss / kernel crashes?

If not, I think this sentence is quite misleading.

---

As far as I understand from a 2-minute research:

* ZFS only refuses an import without `-f` when the pool wasn't exported and was last imported under a different hostid ("previously in use from another system").
* After a power loss on the normal host, the hostid still matches `networking.hostId`, so the next boot should import without `-f`.
* The cases that do need it:
  - You imported the pool from a live ISO or another machine and didn't export it.
  - `networking.hostId` changed.
  - The disks were moved to another machine.

Is that correct?

If yes, I think we should reword it, e.g. to

> You should only need to do this if the pool was last imported by another system (e.g. a live ISO, or plugged into a different computer) without being cleanly `zfs export`ed from it.
