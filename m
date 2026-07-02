From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Thu, 02 Jul 2026 04:42:27 +0000
Message-ID: <537659.rc3510513018@nixpkgs.nixlore.dev>
In-Reply-To: <537659.r4614515754@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev> <537659.r4614515754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#discussion_r3510513018
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/lib/cmake.nix b/pkgs/build-support/lib/cmake.nix
> @@ -48,11 +48,21 @@ let
> [...]
>  
>    makeCMakeFlags =
> -    {
> -      cmakeFlags ? [ ],
> -      ...
> -    }:
> -    cmakeFlags ++ cmakeFlags';
> +    # `makeCMakeFlags` runs for every single `mkDerivation` call, so avoid

Does this actually matter?
Nix has builtin optimizations for concating empty lists, where it returns the other side of the join if one side is empty.
