From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zfs: less footguns
Date: Sun, 03 May 2026 20:08:55 +0000
Message-ID: <495581.rc3178691717@nixpkgs.nixlore.dev>
In-Reply-To: <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
References: <495581@nixpkgs.nixlore.dev> <495581.patch.17fd12ce9c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495581#discussion_r3178691717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -698,12 +701,25 @@ in
> [...]
> +            options.boot.zfs.forceImportRoot.definitionsWithLocations == [
> +              {
> +                inherit (__curPos) file;
> +                value = true;
> +              }
> +            ]
> +          )
> +          "`boot.zfs.forceImportRoot` is using the default value of `true`. It is highly recommended to set it to `false`, the new default from 26.11 on, to reduce the risk of data loss. Alternatively, you can silence this warning by explicitly setting it to `true`.";

This is generally bad advice to most users, e.g: if you ever debug your system by booting a live iso, you can than no longer boot your system unless you know that you need to edit the boot parameter after that. From the amount of help I already gave friends regarding this, especially when setting up their systems for the first time in combination with luks or when you are in a hurry because production just broke down and things do not boot, you are not thinking about this at all and as the import failure is not well logged or obvious. In my experience it usually fails silently and the machine is just not coming back up.

I think for many people will come to the conclusion that either there entire NixOS installation is broken and they need to reinstall or that ZFS on NixOS is not easy and complicated. That both results in a waste of time for end users or that they switch to another distro.

Also this might not be possible if you have disabled editing boot parameters for security reasons which would require you to boot into a live iso again.

IMO ZFS entire host id concept is an advanced feature the average user does not need and it only complicates things. I think for a better user experience for beginners and intermediate users would be to not require host ids at all.

And I do not think it is that easy to loose data by setting that option, in fact I do not think I ever lost data by booting the wrong disk (happened a couple of times) but I've lost data a couple of time by using `-f` options in zfs clis. This description makes it sound like it is easy or likely to loose data by keeping this setting which is in my opinion wrong.

I think this should be reverted and the plan to change the default for this setting should be discarded.
