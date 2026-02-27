From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Fri, 27 Feb 2026 19:15:19 +0000
Message-ID: <463720.rc2865814934@nixpkgs.nixlore.dev>
In-Reply-To: <463720.rc2716378403@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev> <463720.rc2716378403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#discussion_r2865814934
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -250,6 +251,17 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ optionals stdenv.targetPlatform.isMusl [
>        "${setTarget}.musl-root=${pkgsBuildTarget.targetPackages.stdenv.cc.libc}"
>      ]
> +    ++ optionals stdenv.targetPlatform.isWasi (
> +      let
> +        wasiSysRoot = runCommand "wasi-sysroot" { } ''
> +          mkdir -p $out/lib
> +          ln -s ${pkgsBuildTarget.targetPackages.stdenv.cc.libc}/lib $out/lib/wasm32-wasip1

`wasm32-wasi` has been renamed to `wasm32-wasip1`, in some tools (like LLVM) `wasm32-wasi` is an *alias* for `wasm32-wasip1`. They should be equivalent.

`wasm32-wasip2` is the more modern target, while `wasm32-wasip3` is still in-development.

I'm not actually sure which version of wasi `nixpkgs` targets by default, but I'd guess it's `wasm32-wasip1`.

I would suggest setting `TARGET_TRIPLE=wasm32-wasip1` explicitly
