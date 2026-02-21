From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: eliminate unnecessary `__curPos` usage in nixpkgs
Date: Sat, 21 Feb 2026 22:08:46 +0000
Message-ID: <491160.rc2836720369@nixpkgs.nixlore.dev>
In-Reply-To: <491160.patch.ae276351ab53@nixpkgs.nixlore.dev>
References: <491160@nixpkgs.nixlore.dev> <491160.patch.ae276351ab53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491160#discussion_r2836720369
X-GitHub-Login: SigmaSquadron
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

As these changes are pretty complex already, we should leave any refractors that affect FODs for later.
