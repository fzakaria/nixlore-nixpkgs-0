From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yara: 4.5.2 -> 4.5.4
Date: Thu, 04 Sep 2025 11:51:52 +0000
Message-ID: <437734.rc2321806943@nixpkgs.nixlore.dev>
In-Reply-To: <437734.patch.9e7f2c9bd1d9@nixpkgs.nixlore.dev>
References: <437734@nixpkgs.nixlore.dev> <437734.patch.9e7f2c9bd1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437734#discussion_r2321806943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yara/package.nix b/pkgs/by-name/ya/yara/package.nix
> @@ -54,13 +54,17 @@ stdenv.mkDerivation rec {
>  
>    doCheck = enableStatic;
>  
> +  preFixup = ''
> +    patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" $out/bin/yara

I am a bit lost why this line is required. We should probably add a comment.
