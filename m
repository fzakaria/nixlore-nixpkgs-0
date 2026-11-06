From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw, fteqw-dedicated, fteqcc: move to by-name
Date: Fri, 06 Nov 2026 11:57:43 +0000
Message-ID: <581678.rc4492150144@nixpkgs.nixlore.dev>
In-Reply-To: <581678.patch.7418683d1f77@nixpkgs.nixlore.dev>
References: <581678@nixpkgs.nixlore.dev> <581678.patch.7418683d1f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581678#discussion_r4492150144
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9280,8 +9280,11 @@ with pkgs;
> [...]
> -    fteqw
> +  inherit
> +    ({
> +      fteqw-dedicated = callPackage ../by-name/ft/fteqw/fteqw-dedicated.nix { };
> +      fteqcc = callPackage ../by-name/ft/fteqw/fteqcc.nix { };
> +    })
>      fteqw-dedicated
>      fteqcc

Is it like this for a reason? (e.g. CI complaining)
Or could you just skip the inherit and set the attrs directly?
