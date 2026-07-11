From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: fix cross-compilation
Date: Sat, 11 Jul 2026 21:38:24 +0000
Message-ID: <539834.rc3565080717@nixpkgs.nixlore.dev>
In-Reply-To: <539834.rc3556026382@nixpkgs.nixlore.dev>
References: <539834@nixpkgs.nixlore.dev> <539834.rc3556026382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539834#discussion_r3565080717
X-GitHub-Login: SuperSandro2000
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

Yeah, I would also move it down unless we use it in more places.
