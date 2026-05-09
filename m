From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix build with llvm 22 for several packages
Date: Sat, 09 May 2026 20:41:51 +0000
Message-ID: <494634.rc3213861567@nixpkgs.nixlore.dev>
In-Reply-To: <494634.rc3213530838@nixpkgs.nixlore.dev>
References: <494634@nixpkgs.nixlore.dev> <494634.rc3213530838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494634#discussion_r3213861567
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gb/gbenchmark/package.nix b/pkgs/by-name/gb/gbenchmark/package.nix
> @@ -39,7 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
>    #
>    # This might be a problem with our Clang, as it does not reproduce
>    # with Xcode, but we just work around it by silencing the warning.
> -  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-c++17-attribute-extensions";
> +  env.NIX_CFLAGS_COMPILE =
> +    "-Wno-error=c2y-extensions"
> +    + lib.optionalString stdenv.cc.isClang "-Wno-c++17-attribute-extensions";

Oh well spotted. As you say
```bash
$ nix-shell -A gbenchmark --run 'echo $NIX_CFLAGS_COMPILE'
-Wno-error=c2y-extensions-Wno-c++17-attribute-extensions -frandom-seed=9x5r6wm37q ...
```
It somehow still worked, or at least the first of the two `-Wno` was active? 
I converted everything to use `lib.join " "`.
