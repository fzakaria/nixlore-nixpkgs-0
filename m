From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gcc-unwrapped: enable static-pie by default for static builds
Date: Sat, 02 May 2026 19:40:41 +0000
Message-ID: <515233.rc3177126615@nixpkgs.nixlore.dev>
In-Reply-To: <515233.patch.10d1e4bc7bcb@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev> <515233.patch.10d1e4bc7bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233#discussion_r3177126615
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
> @@ -19,7 +19,8 @@
>    cargo,
>    staticCompiler ? false,
>    enableShared ? stdenv.targetPlatform.hasSharedLibraries,
> -  enableDefaultPie ? stdenv.targetPlatform.hasSharedLibraries,
> +  enableDefaultPie ? stdenv.targetPlatform.canReloc,
> +  enableDefaultStaticPie ? enableDefaultPie, # static -> static-pie

I don't think there is a need for an extra option. We can just add the specs flags when `targetPlatform.isStatic && enableDefaultPie`, or maybe even just the latter.
