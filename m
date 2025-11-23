From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: support template-haskell and test suites when cross compiling
Date: Sun, 23 Nov 2025 08:48:26 +0000
Message-ID: <445672.rc2553884343@nixpkgs.nixlore.dev>
In-Reply-To: <445672.rc2483933249@nixpkgs.nixlore.dev>
References: <445672@nixpkgs.nixlore.dev> <445672.rc2483933249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445672#discussion_r2553884343
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -639,7 +639,7 @@ stdenv.mkDerivation (
>        "--with-ffi-includes=${targetLibs.libffi.dev}/include"
>        "--with-ffi-libraries=${targetLibs.libffi.out}/lib"
>      ]
> -    ++ lib.optionals (targetPlatform == hostPlatform && !enableNativeBignum) [
> +    ++ lib.optionals (!enableNativeBignum && !targetPlatform.isGhcjs && !targetPlatform.isWasm) [
>        "--with-gmp-includes=${targetLibs.gmp.dev}/include"
>        "--with-gmp-libraries=${targetLibs.gmp.out}/lib"

- This doesn't change whether GMP is used or not (this depends solely on `enableNativeBignum`). The point of this condition was probably not to use the `--with-gmp-*` flags if we're building a cross compiler since this can cause to incorrect paths or `-L` flags being used by Hadrian since it doesn't actually distinguish between host and target gmp. Instead the idea is to just let the cc wrapper figure it out. The downside of this is usually that the package db entries don't have the necessary paths. Would need some blaming to figure out why this was added originally.
- @alexfmpe We did you end up enabling the flag again? Does this solve a specific problem?
- The `targetPlatform.isGhcjs` is redundant since we already flick on `enableNativeBignum` for that. We could do the same for wasm, but I don't entirely see the point since it's purely theoretical.

```suggestion
    ++ lib.optionals (!enableNativeBignum) [
      "--with-gmp-includes=${targetLibs.gmp.dev}/include"
      "--with-gmp-libraries=${targetLibs.gmp.out}/lib"
```
