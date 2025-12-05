From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Fri, 05 Dec 2025 05:10:06 +0000
Message-ID: <445672.rc2591421032@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2573600404@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2573600404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2591421032
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -541,7 +607,7 @@ let
>        export GHC_PACKAGE_PATH="''${NIX_GHC_PACKAGE_PATH_FOR_TEST}"
>      fi
>  
> -    exec "$@"
> +    exec ${if (isCross && crossSupport.canCheck) then "node" else crossSupport.emulator} "$@"

https://github.com/NixOS/nixpkgs/pull/468007
