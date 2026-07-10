From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix cross-compilation
Date: Fri, 10 Jul 2026 02:33:45 +0000
Message-ID: <539834.rc3556026382@nixpkgs.nixlore.dev>
In-Reply-To: <539834.patch.65d6f843221f@nixpkgs.nixlore.dev>
References: <539834@nixpkgs.nixlore.dev> <539834.patch.65d6f843221f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539834#discussion_r3556026382
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdal/package.nix b/pkgs/by-name/gd/gdal/package.nix
> @@ -79,8 +79,11 @@
>    xz,
>    zlib,
>    zstd,
> +  buildPackages,
>  }:
> -
> +let
> +  isCross = !(stdenv.buildPlatform.canExecute stdenv.hostPlatform);

Why does this need to be in `let`?
