From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: pass kernel build flags correctly
Date: Thu, 21 Aug 2025 11:54:40 +0000
Message-ID: <435553.rc2290816499@nixpkgs.nixlore.dev>
In-Reply-To: <435553.patch.af5dd576e083@nixpkgs.nixlore.dev>
References: <435553@nixpkgs.nixlore.dev> <435553.patch.af5dd576e083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435553#discussion_r2290816499
X-GitHub-Login: emilazy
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

This scares me a little bit if we happen to introduce variables that shouldn’t get the `KERNEL_` prefix later, but I guess at worst it’d most likely be harmless.
