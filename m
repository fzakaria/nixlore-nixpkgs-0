From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Thu, 23 Oct 2025 09:19:30 +0000
Message-ID: <445672.rc2454471500@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.ec6331eee204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2454471500
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -541,7 +623,12 @@ let
>        export GHC_PACKAGE_PATH="''${NIX_GHC_PACKAGE_PATH_FOR_TEST}"
>      fi
>  
> -    exec "$@"
> +    ${
> +      if (isCross && crossSupport.canCheck pname) then
> +        (if stdenv.hostPlatform.isGhcjs then "node" else crossSupport.emulator) + " $@"

Seems like we're missing quotes here, compated to the `exec` call below:


```suggestion
        (if stdenv.hostPlatform.isGhcjs then "node" else crossSupport.emulator) + '' "$@"''
```
