From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Enable systemd stage 1 by default
Date: Wed, 08 Apr 2026 01:26:59 +0000
Message-ID: <435781.rc3048724310@nixpkgs.nixlore.dev>
In-Reply-To: <435781.patch.5620d245adf0@nixpkgs.nixlore.dev>
References: <435781@nixpkgs.nixlore.dev> <435781.patch.5620d245adf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435781#discussion_r3048724310
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/boot-problems.section.md b/nixos/doc/manual/administration/boot-problems.section.md
> @@ -1,41 +1,61 @@
> [...]
> +  :::
> +
>  `boot.debug1mounts`
>  
>  : Like `boot.debug1` or `boot.debug1devices`, but runs stage1 until all filesystems that are mounted during initrd are mounted (see [neededForBoot](#opt-fileSystems._name_.neededForBoot)). As a motivating example, this could be useful if you've forgotten to set [neededForBoot](#opt-fileSystems._name_.neededForBoot) on a file system.
>  
> +  ::: {.note}
> +  systemd stage 1 alternative: `rd.systemd.break=pre-switch-root`

Should the following services be included in the default upstreamUnits?
```
breakpoint-pre-udev.service
breakpoint-pre-basic.service
breakpoint-pre-mount.service
breakpoint-pre-switch-root.service
```
