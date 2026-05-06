From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-{web,desktop}: 1.12.14 -> 1.12.18
Date: Wed, 06 May 2026 12:35:17 +0000
Message-ID: <517294.rc3195432631@nixpkgs.nixlore.dev>
In-Reply-To: <517294.patch.41f0dc0b5c68@nixpkgs.nixlore.dev>
References: <517294@nixpkgs.nixlore.dev> <517294.patch.41f0dc0b5c68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517294#discussion_r3195432631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -83,13 +85,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      runHook preBuild
>  
>      export VERSION=${finalAttrs.version}
>  
> -    pnpm -C apps/desktop run build:ts
> -    pnpm -C apps/desktop run build:res
> +    faketty pnpm -C apps/desktop exec nx build:ts
> +    faketty pnpm -C apps/desktop exec nx build:res

I think I worked around similar issues by piping to cat but I think this is also acceptable and fine by me.
