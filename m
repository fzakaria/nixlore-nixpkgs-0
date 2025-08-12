From: "r0chd" <r0chd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sccache: add distributed features (dist-client, dist-server)
Date: Tue, 12 Aug 2025 19:36:40 +0000
Message-ID: <433155.rc2270983823@nixpkgs.nixlore.dev>
In-Reply-To: <433155.rc2270958886@nixpkgs.nixlore.dev>
References: <433155@nixpkgs.nixlore.dev> <433155.rc2270958886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433155#discussion_r2270983823
X-GitHub-Login: r0chd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/sccache/package.nix b/pkgs/by-name/sc/sccache/package.nix
> @@ -4,10 +4,13 @@
> [...]
>    openssl,
> +  distributed ? false,
>  }:
> -
> -rustPlatform.buildRustPackage rec {
> +let
>    version = "0.10.0";
> +in

no problem, maybe while we're at it, I could get rid of `with` as well?
