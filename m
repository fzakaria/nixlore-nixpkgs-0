From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninja: add ninjaMinimal variant
Date: Wed, 18 Nov 2026 19:11:23 +0000
Message-ID: <582739.rc4619396280@nixpkgs.nixlore.dev>
In-Reply-To: <582739.patch.e27fc9c983c1@nixpkgs.nixlore.dev>
References: <582739@nixpkgs.nixlore.dev> <582739.patch.e27fc9c983c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582739#discussion_r4619396280
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
> @@ -40,11 +47,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>    nativeBuildInputs = [
> -    python3
> -    re2c
> +    python3Minimal
>      installShellFiles
>    ]
> +  ++ lib.optionals (!minimal) [

One nit; since it’s only one item can we use lib optional here
