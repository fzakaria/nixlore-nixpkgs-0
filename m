From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] set default zonedir to match fhs
Date: Sun, 21 Jun 2026 15:01:32 +0000
Message-ID: <491193.rc3448613020@nixpkgs.nixlore.dev>
In-Reply-To: <491193.patch.8746d3caee7a@nixpkgs.nixlore.dev>
References: <491193@nixpkgs.nixlore.dev> <491193.patch.8746d3caee7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491193#discussion_r3448613020
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -208,7 +208,11 @@ stdenv.mkDerivation (
>  
>      makeFlags =
>        (args.makeFlags or [ ])
> -      ++ [ "OBJCOPY=${stdenv.cc.targetPrefix}objcopy" ]
> +      ++ [
> +        "OBJCOPY=${stdenv.cc.targetPrefix}objcopy"
> +        # zonedir does nothing on NixOS but is important for non-NixOS.
> +        "zonedir=/usr/share/zoneinfo"

Can you maybe link your PR here as well?
You have a nice writeup here and that would make sure future-me or someone else finds this again when asking what this is about.
