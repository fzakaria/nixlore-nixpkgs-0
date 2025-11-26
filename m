From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylance-cli: 0.7.1 -> 0.7.4, add version test
Date: Wed, 26 Nov 2025 10:38:40 +0000
Message-ID: <464612.rc2564466771@nixpkgs.nixlore.dev>
In-Reply-To: <464612.rc2564327665@nixpkgs.nixlore.dev>
References: <464612@nixpkgs.nixlore.dev> <464612.rc2564327665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464612#discussion_r2564466771
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stylance-cli/package.nix b/pkgs/by-name/st/stylance-cli/package.nix
> @@ -2,17 +2,26 @@
>    lib,
>    rustPlatform,
>    fetchCrate,
> +  testers,
>  }:
> -rustPlatform.buildRustPackage rec {
> +let
>    pname = "stylance-cli";

From that comment:
> It's clear why repo = finalAttrs.pname is an anti-pattern

Yet that's what you asked me to do.

Is there some consensus around this? Or do I just have to guess which approach to go with and hope it aligns with whoever is reviewing my PR?

Also, as I stated `finalAttrs` isn't even being used now without `testers.testVersion`. Should I add it back just so overriding the version propagates into the src?
