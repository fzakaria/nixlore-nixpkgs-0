From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Thu, 19 Mar 2026 18:47:28 +0000
Message-ID: <491160.rc2962047819@nixpkgs.nixlore.dev>
In-Reply-To: <491160.rc2836720369@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev> <491160.rc2836720369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160#discussion_r2962047819
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
> @@ -13,14 +13,15 @@ let
> [...]
>          pname = package;
>          version = elk7Version;
>  
>          src = fetchFromGitHub {
>            owner = "elastic";
>            repo = "beats";
> -          rev = "v${version}";
> +          tag = "v${finalAttrs.version}";

I verified this doesn't affect the FOD. The derivation path is identical before and after the change, and I also ran nix-build --check on filebeat7.src which re-fetched the tarball and confirmed the output hash matches. The rev to tag change in fetchFromGitHub is purely cosmetic at the Nix level.
