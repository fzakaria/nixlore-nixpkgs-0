From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: pass kernel build flags correctly
Date: Thu, 21 Aug 2025 12:06:39 +0000
Message-ID: <435553.rc2290845468@nixpkgs.nixlore.dev>
In-Reply-To: <435553.rc2290816499@nixpkgs.nixlore.dev>
References: <435553@nixpkgs.nixlore.dev> <435553.rc2290816499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435553#discussion_r2290845468
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -221,11 +221,9 @@ let
>            "--with-linux=${kernel.dev}/lib/modules/${kernel.modDirVersion}/source"
>            "--with-linux-obj=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
>          ]
> -        ++ kernelModuleMakeFlags
> +        ++ map (f: "KERNEL_${f}") kernelModuleMakeFlags

My thoughts exactly. It would be strange for ZFS to introduce a variable called `KERNEL_X` that is for something other than setting the `X` passed to the kernel..
