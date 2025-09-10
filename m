From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Wed, 10 Sep 2025 17:49:38 +0000
Message-ID: <439314.rc2337497446@nixpkgs.nixlore.dev>
In-Reply-To: <439314.rc2337484843@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev> <439314.rc2337484843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#discussion_r2337497446
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -19,6 +19,7 @@
>    cargo,
>    staticCompiler ? false,
>    enableShared ? stdenv.targetPlatform.hasSharedLibraries,
> +  enableDefaultPie ? stdenv.targetPlatform.hasSharedLibraries,

We apparently already default the hardening flag on for Musl (except on ARM, for some reason…?), so I guess our static builds are already using PIE, and that’s also probably why some things disable it conditional on Musl.

I think Alpine has a patch for default static PIE. It might just be a matter of adjusting spec files.
