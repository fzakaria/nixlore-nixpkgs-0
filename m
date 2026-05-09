From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: fix build for < 9.10 on darwin
Date: Sat, 09 May 2026 06:27:30 +0000
Message-ID: <517899.rc3212626404@nixpkgs.nixlore.dev>
In-Reply-To: <517899.patch.94fda3c5d0e9@nixpkgs.nixlore.dev>
References: <517899@nixpkgs.nixlore.dev> <517899.patch.94fda3c5d0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517899#discussion_r3212626404
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
> @@ -315,6 +315,17 @@ stdenv.mkDerivation (
>        ./ghc-9.4-rts-package-db-libnuma-dirs.patch
>      ]
>  
> +    # Fix C++ standard library detection when using a compiler that is
> +    # strict about CC vs CXX for linking. Backported from GHC 9.10.
> +    # https://gitlab.haskell.org/ghc/ghc/-/issues/23118
> +    ++ lib.optionals (hostPlatform.isDarwin && lib.versionOlder version "9.10") [

I think we don't need the version conditions in `common-make-native-bignum.nix`, because we can only build older compilers with that file anyway.


```suggestion
    ++ lib.optionals (hostPlatform.isDarwin) [
```
