From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libutempter: Fix static build
Date: Wed, 08 Apr 2026 14:18:43 +0000
Message-ID: <486982.rc3051964237@nixpkgs.nixlore.dev>
In-Reply-To: <486982.patch.2ddb689d3647@nixpkgs.nixlore.dev>
References: <486982@nixpkgs.nixlore.dev> <486982.patch.2ddb689d3647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486982#discussion_r3051964237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libutempter/package.nix b/pkgs/by-name/li/libutempter/package.nix
> @@ -24,12 +24,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  preInstall = lib.optionalString stdenv.hostPlatform.isStatic ''
> +    touch libutempter.so
> +  '';
> +
> +  postInstall = lib.optionalString stdenv.hostPlatform.isStatic ''
> +    rm -v $out/lib/libutempter.so*
> +  '';

Why are we doing this?
