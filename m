From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.asus-ec-sensors: install module through modules_install
Date: Fri, 13 Nov 2026 03:33:19 +0000
Message-ID: <587487.rc4559349692@nixpkgs.nixlore.dev>
In-Reply-To: <587487.patch.2f95dfa7ae42@nixpkgs.nixlore.dev>
References: <587487@nixpkgs.nixlore.dev> <587487.patch.2f95dfa7ae42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587487#discussion_r4559349692
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/asus-ec-sensors/default.nix b/pkgs/os-specific/linux/asus-ec-sensors/default.nix
> @@ -6,6 +6,9 @@
>    kernelModuleMakeFlags,
>  }:
>  
> +let
> +  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";

```suggestion
  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}";
```
The upstream makefile uses $KBDIR which appends /build to $KDIR.
