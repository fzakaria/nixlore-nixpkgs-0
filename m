From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Tue, 02 Dec 2025 14:34:51 +0000
Message-ID: <445672.rc2581456706@nixpkgs.nixlore.dev>
In-Reply-To: <445672.patch.95de67a646c0@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.patch.95de67a646c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2581456706
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -342,7 +342,7 @@ let
>        "*.*.ghc.c.opts += -optc-std=gnu99"
>      ]
>      # Inform GHC that we can't load dynamic libraries which forces iserv-proxy to load static libraries.
> -    ++ lib.optionals targetPlatform.isStatic [
> +    ++ lib.optionals (targetPlatform.isAndroid || targetPlatform.isStatic) [

You had the android condition here, but I didn't merge it, yet and instead put it into a separate commit.

I can't make android work with it, I still always get:

```
qemu-aarch64: Could not open '/system/bin/linker64': No such file or directory
```

I tried:

```
NIXPKGS_ALLOW_UNFREE=1 nix-build -A pkgsCross.aarch64-android-prebuilt.haskell.packages.native-bignum.ghc910.th-orphans
```

And the same for GHC 9.12 - it fails with the same error.

GHC 9.8 fails because it can't apply an android related patch, I doubt you had been testing with that before.

What did you do that made the `isAndroid` condition here an improvement?
