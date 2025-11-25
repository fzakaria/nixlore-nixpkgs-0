From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: add a few missing build-time options
Date: Tue, 25 Nov 2025 03:25:19 +0000
Message-ID: <446397.rc2558429841@nixpkgs.nixlore.dev>
In-Reply-To: <446397.rc2556367524@nixpkgs.nixlore.dev>
References: <446397@nixpkgs.nixlore.dev> <446397.rc2556367524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446397#discussion_r2558429841
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glaze/package.nix b/pkgs/by-name/gl/glaze/package.nix
> @@ -3,7 +3,10 @@
>    stdenv,
>    fetchFromGitHub,
>    cmake,
> -  enableAvx2 ? false,
> +  openssl,
> +  enableSIMD ? false,

yes, but we don't want this because we cannot assume the hardware capabilities for SIMD when serving it through the cache
