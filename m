From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk_6_0: Fix build on powerpc64
Date: Thu, 07 May 2026 20:10:38 +0000
Message-ID: <517759.rc3204397774@nixpkgs.nixlore.dev>
In-Reply-To: <517759.patch.179eb00e1825@nixpkgs.nixlore.dev>
References: <517759@nixpkgs.nixlore.dev> <517759.patch.179eb00e1825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517759#discussion_r3204397774
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -255,6 +255,13 @@ clangStdenv.mkDerivation (finalAttrs: {
>      moveToOutput "share/doc" "$devdoc"
>    '';
>  
> +  env = {
> +    # On powerpc64, clang seems to indicate target support for AltiVec SIMD extension by default (GCC requires explicit opt-in).
> +    # WTF includes some libraries that try to use AltiVec & VSX when available, but they throw up issues on AltiVec without VSX. :(
> +    # Explicitly tell clang to not expose AltiVec support. Fixes FTBFS, and matches target baseline.
> +    NIX_CFLAGS_COMPILE = lib.optionalString (clangStdenv.hostPlatform.isPower64 && clangStdenv.hostPlatform.isBigEndian) "-mno-altivec";

Can avoid rebuilds on unaffected systems like this, if you prefer.
```suggestion
  env = lib.optionalAttrs (clangStdenv.hostPlatform.isPower64 && clangStdenv.hostPlatform.isBigEndian) {
    # On powerpc64, clang seems to indicate target support for AltiVec SIMD extension by default (GCC requires explicit opt-in).
    # WTF includes some libraries that try to use AltiVec & VSX when available, but they throw up issues on AltiVec without VSX. :(
    # Explicitly tell clang to not expose AltiVec support. Fixes FTBFS, and matches target baseline.
    NIX_CFLAGS_COMPILE = "-mno-altivec";
```
