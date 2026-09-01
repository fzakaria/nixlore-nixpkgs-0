From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextpnr: Update to 0.11.1 and add support for nexus and gatemate
Date: Tue, 01 Sep 2026 23:51:40 +0000
Message-ID: <557828.rc3909487775@nixpkgs.nixlore.dev>
In-Reply-To: <557828.patch.5414d6db3541@nixpkgs.nixlore.dev>
References: <557828@nixpkgs.nixlore.dev> <557828.patch.5414d6db3541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557828#discussion_r3909487775
X-GitHub-Login: wegank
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

Having `rm -rf $out/.git` straight after `leaveDotGit = true;` doesn't seem intuitive to me. Is that really needed?
