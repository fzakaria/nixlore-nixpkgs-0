From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Mon, 13 Oct 2025 04:57:16 +0000
Message-ID: <445672.rc2425218948@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2425218948
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -616,7 +617,12 @@ let
> [...]
>      fi
>  
> -    ${if crossSupport.doCheck pname then crossSupport.emulator + " $@" else ''exec "$@"''}
> +    ${
> +      if !(crossSupport.doCheck pname) then
> +        ''exec "$@"''
> +      else
> +        (if stdenv.hostPlatform.isGhcjs then "node" else crossSupport.emulator) + " $@"

Given
https://github.com/NixOS/nixpkgs/blob/830698dc3b3691c00b09e7e1281e1b6a9fa7e2a6/lib/systems/default.nix#L393-L394
I wonder if we want to make `node` canonical emulator for `isJavascript`
