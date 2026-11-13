From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.ajantv2: install module through modules_install
Date: Fri, 13 Nov 2026 04:23:06 +0000
Message-ID: <587470.rc4559626001@nixpkgs.nixlore.dev>
In-Reply-To: <587470.patch.36651e1a540c@nixpkgs.nixlore.dev>
References: <587470@nixpkgs.nixlore.dev> <587470.patch.36651e1a540c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587470#discussion_r4559626001
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
> @@ -4,6 +4,9 @@
>    kernelModuleMakeFlags,
>    libajantv2,
>  }:
> +let
> +  KDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
> +in

```suggestion
```
By removing the `installFlags`, we can inline this.
