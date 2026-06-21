From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backrest: 1.10.1 -> 1.13.0
Date: Sun, 21 Jun 2026 14:54:27 +0000
Message-ID: <491229.rc3448604173@nixpkgs.nixlore.dev>
In-Reply-To: <491229.rc3446050934@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev> <491229.rc3446050934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229#discussion_r3448604173
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
> @@ -68,16 +106,26 @@ buildGoModule {
> [...]
>  
> +  ldflags = [
> +    "-s"
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
>    preBuild = ''
> +    ldflags+=" -X main.commit=$(cat COMMIT)"

Indeed, you're right.
