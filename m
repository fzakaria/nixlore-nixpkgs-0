From: "gitRaiku" <gitRaiku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextpnr: Update to 0.11.1 and add support for nexus and gatemate
Date: Wed, 02 Sep 2026 09:15:40 +0000
Message-ID: <557828.rc3912563076@nixpkgs.nixlore.dev>
In-Reply-To: <557828.rc3909487775@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev> <557828.rc3909487775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828#discussion_r3912563076
X-GitHub-Login: gitRaiku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nextpnr/package.nix b/pkgs/by-name/ne/nextpnr/package.nix
> @@ -28,33 +48,78 @@ let
> [...]
>      repo = "nextpnr";
> -    tag = "nextpnr-${finalAttrs.version}";
> +    rev = "dec04b3b6494c8b14e8a91701dd9186c6e0ff7d9";
> +    hash = "sha256-ypT3koRlQLDU9lcj+jnB8/nxAAf38QN4UlmpevNZ5ts=";
>      fetchSubmodules = true;
> -    hash = "sha256-goHHEvkBw+9s3RHGfQtRaueXRBnoI14TmfGmb+1WPAY=";
> +    leaveDotGit = true;
> +    postFetch = "rm -rf $out/.git";

This was to solve the this issue introduced by fetching submodules with the git fetcher: https://github.com/NixOS/nixpkgs/issues/100498 as I have had a package fail to reproduce due to what i assume to be this issue. However, this may have been solved in https://github.com/NixOS/nixpkgs/issues/524215 but I am not sure whether the fix is for the same problem.

I did however sanity check myself to make sure i'm not the only package adding this piece of code and it seems that typst is also doing the same thing https://github.com/NixOS/nixpkgs/blob/92d5583dbf34ea1f197ca6903c0a103e65cbbf07/pkgs/by-name/ty/typst/package.nix#L24

So I would still lean into keeping this the way it is for the time being, as it does not break anything as far as I know.
