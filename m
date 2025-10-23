From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: more pkgsCross.ucrt64 fixes
Date: Thu, 23 Oct 2025 08:51:52 +0000
Message-ID: <449004.rc2454399103@nixpkgs.nixlore.dev>
In-Reply-To: <449004.patch.b4de5e37147e@nixpkgs.nixlore.dev>
References: <449004@nixpkgs.nixlore.dev> <449004.patch.b4de5e37147e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449004#discussion_r2454399103
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -55,7 +55,7 @@
>    gmp,
>  
>    # If enabled, use -fPIC when compiling static libs.
> -  enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform,
> +  enableRelocatedStaticLibs ? stdenv.targetPlatform != stdenv.hostPlatform && !stdenv.targetPlatform.isWindows,

The formatting is fixed in the last commit, but the change is introduced in the first. Let's clean that up and fix the formatting in the fix commit already.
