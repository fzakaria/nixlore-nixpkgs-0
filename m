From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] _4ti2: fix cross-compiles and parallel builds
Date: Wed, 19 Aug 2026 18:22:10 +0000
Message-ID: <554385.rc3815641199@nixpkgs.nixlore.dev>
In-Reply-To: <554385.rc3815628089@nixpkgs.nixlore.dev>
References: <554385@nixpkgs.nixlore.dev> <554385.rc3815628089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554385#discussion_r3815641199
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_4/_4ti2/package.nix b/pkgs/by-name/_4/_4ti2/package.nix
> @@ -37,7 +42,11 @@ stdenv.mkDerivation (finalAttrs: {
>      gmp
>    ];
>  
> -  enableParallelBuilding = true;
> +  preBuild = ''

Yes, but it also calls (I assume) `-j$NIX_BUILD_CORES` in `installPhase`, which is what causes the build to fail.
