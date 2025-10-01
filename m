From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scotch: 7.0.9 -> 7.0.10
Date: Wed, 01 Oct 2025 10:25:56 +0000
Message-ID: <447645.rc2394107034@nixpkgs.nixlore.dev>
In-Reply-To: <447645.patch.36214220d7c4@nixpkgs.nixlore.dev>
References: <447645@nixpkgs.nixlore.dev> <447645.patch.36214220d7c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447645#discussion_r2394107034
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -37,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "BUILD_PTSCOTCH" withPtScotch)
>      # Prefix Scotch version of MeTiS routines
>      (lib.cmakeBool "SCOTCH_METIS_PREFIX" true)
> -    # building tests is broken with SCOTCH_METIS_PREFIX enabled in 7.0.9
> +    # building tests is broken with SCOTCH_METIS_PREFIX enabled, at least since 7.0.9

it is broken right in 7.0.8..7.0.9 with SCOTCH_METIS_PREFIX enabled, i will try to bisect the commits and find the cause. Hope we can remove these two line in the next release.
