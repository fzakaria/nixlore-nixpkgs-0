From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Sun, 25 Jan 2026 18:40:02 +0000
Message-ID: <463720.rc2725812877@nixpkgs.nixlore.dev>
In-Reply-To: <463720.rc2716378403@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev> <463720.rc2716378403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#discussion_r2725812877
X-GitHub-Login: diogotcorreia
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

I agree, but I'm a bit confused about what version wasi-libc is building. Afaict, nixpkgs only has `pkgsCross.wasi32` which is `wasm32-wasi` (according to `pkgsCross.wasi32.stdenv.system`).
But this target appears to have been renamed to `wasm32-wasip1` (at least in rust): https://github.com/rust-lang/compiler-team/issues/607

There is also `wasm32-wasip2` and `wasm32-wasip3`, which don't appear to be supported in nixpkgs.

From my limited knowledge of cmake, it appears that wasi-libc builds `wasm32-wasip1` by default: https://github.com/WebAssembly/wasi-libc/blob/d1b9bdb665ee6eeebbbd6f85692a06f69e33eada/CMakeLists.txt#L39

So a few questions: 
1. Should we symlink just `wasm32-wasip1`, or also `wasm32-wasi`?
2. Instead of symlinks, should we just set `TARGET_TRIPLE` and `SYSROOT_LIB` like upstream does? This probably breaks a lot of stuff I'd assume.
   https://github.com/WebAssembly/wasi-libc/blob/d1b9bdb665ee6eeebbbd6f85692a06f69e33eada/CMakeLists.txt#L111-L112
   https://github.com/WebAssembly/wasi-sdk/blob/1e896871f60255dbbe8925485b733acf3b45111b/cmake/wasi-sdk-sysroot.cmake#L171
3. If so, how do we deal with `wasm32-wasi` vs `wasm32-wasip1`?

Pinging @rvolosatovs and @wucke13 since you are the maintainers of the wasilibc package.
