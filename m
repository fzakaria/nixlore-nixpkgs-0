From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_{24,25}: Fully bootstrap from source on supported platforms
Date: Thu, 21 Aug 2025 13:46:44 +0000
Message-ID: <435345.rc2291127592@nixpkgs.nixlore.dev>
In-Reply-To: <435345.rc2290531807@nixpkgs.nixlore.dev>
References: <435345@nixpkgs.nixlore.dev> <435345.rc2290531807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435345#discussion_r2291127592
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
> @@ -0,0 +1,192 @@
> [...]
> +
> +  # We need a target compiler which is still runnable at build time,
> +  # to handle the cross-building case where build != host == target
> +  targetCC = pkgsBuildTarget.targetPackages.stdenv.cc;
> +
> +  isCross = stdenv.buildPlatform != stdenv.targetPlatform;
> +in
> +stdenv.mkDerivation (finalAttrs: {

Probably not, if you look down at like 37 you'll notice that it needs specific variables from the `cc` so I don't think this will work. While `gccgo` has the `libc` output that could fix this, regular go builds do not. Therefore, it's easier to just use a stdenv with CC. Good idea though!
