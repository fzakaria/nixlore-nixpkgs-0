From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 15:07:12 +0000
Message-ID: <439258.rc2359787286@nixpkgs.nixlore.dev>
In-Reply-To: <439258.rc2359622623@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev> <439258.rc2359622623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#discussion_r2359787286
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-binary.nix b/pkgs/development/compilers/ghc/9.6.6-binary.nix
> @@ -0,0 +1,386 @@
> [...]
> +
> +  libEnvVar = lib.optionalString stdenv.hostPlatform.isDarwin "DY" + "LD_LIBRARY_PATH";
> +
> +  runtimeDeps = [
> +    targetPackages.stdenv.cc
> +    targetPackages.stdenv.cc.bintools
> +    coreutils # for cat
> +    (lib.getBin llvmPackages.llvm)

How would I test this? Most of the things you prolly find questionable about this file, including this, have just been copied verbatim from https://github.com/loongson-community/nixpkgs/commit/0d111ea822430116bfcc194c7dd2ac1cfec76c98#diff-a2b07ae125c36f8c33f1328ef2820c3518f5df3d99bfcbc3572742016ba17d42 . Haskell is not a language / ecosystem that I typically touch ^^*"*.
