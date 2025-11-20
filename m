From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Thu, 20 Nov 2025 20:44:55 +0000
Message-ID: <463349.rc2547621270@nixpkgs.nixlore.dev>
In-Reply-To: <463349.rc2545331874@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev> <463349.rc2545331874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2547621270
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -194,12 +194,15 @@ stdenv.mkDerivation (finalAttrs: {
>        -o -name '*.target.mk' \
>      \) -exec rm -r {} +
>  
> -    mkdir -p "$packageOut/build"
> +    mkdir -p "$packageOut/build/corePlugin"
> +    cp plugins/manifest.json "$packageOut/build/corePlugin"

Doesn't this need to run first?
https://github.com/extism/js-pdk/blob/06bd074de134e1f6a944199ef47b03e1aec9c9d1/Makefile#L24-L25
