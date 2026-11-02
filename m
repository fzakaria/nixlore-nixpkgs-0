From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cocogitto: un-vendor libgit2 and libz, enable __structuredAttrs
Date: Mon, 02 Nov 2026 12:36:07 +0000
Message-ID: <582199.rc4442450790@nixpkgs.nixlore.dev>
In-Reply-To: <582199.patch.2654d93164ae@nixpkgs.nixlore.dev>
References: <582199@nixpkgs.nixlore.dev> <582199.patch.2654d93164ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582199#discussion_r4442450790
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocogitto/package.nix b/pkgs/by-name/co/cocogitto/package.nix
> @@ -20,13 +24,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>    cargoHash = "sha256-TGcgiXLgxeOO44eNfd9F0VonTTJhOn1iEJwrO65wcxk=";
>  
> +  env = {
> +    LIBGIT2_NO_VENDOR = 1;
> +    LIBZ_SYS_STATIC = 0;
> +  };

these are not necessary, staging-next already sets them by default.
There will probably be a treewide change for removing these, so it makes no sense to have them here.
I built the package with and without them locally and it results in the exact same binary.
```suggestion
```
