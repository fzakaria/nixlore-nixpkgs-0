From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw, fteqw-dedicated, fteqcc: move to by-name
Date: Wed, 11 Nov 2026 20:23:39 +0000
Message-ID: <581678.rc4542886608@nixpkgs.nixlore.dev>
In-Reply-To: <581678.rc4492150144@nixpkgs.nixlore.dev>
References: <581678@nixpkgs.nixlore.dev> <581678.rc4492150144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581678#discussion_r4542886608
X-GitHub-Login: iedame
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

I thought CI would complain, but I tested and it seems to be fine to set directly.

I'm unsure if this move commit still is interesting now that the package maintainer started https://github.com/NixOS/nixpkgs/pull/584981 I guess moving first instead of deleting would be better.
