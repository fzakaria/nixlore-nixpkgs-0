From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: Add IEEE longdouble format
Date: Mon, 11 Aug 2025 14:46:57 +0000
Message-ID: <432809.rc2267015809@nixpkgs.nixlore.dev>
In-Reply-To: <432809.patch.9fb307decad1@nixpkgs.nixlore.dev>
References: <432809@nixpkgs.nixlore.dev> <432809.patch.9fb307decad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432809#discussion_r2267015809
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/numpy/2.nix b/pkgs/development/python-modules/numpy/2.nix
> @@ -54,7 +62,11 @@ let
>          library_dirs = "${blas}/lib";
>          runtime_library_dirs = "${blas}/lib";
>        };
> -    };
> +    } // lib.optionalAttrs (stdenv.buildPlatform != stdenv.hostPlatform) {

I wasn't sure whether we should put this properties section unconditionally. I tend to put it even when not cross compiling - to test this new stdenv feature no matter what.
