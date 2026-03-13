From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Fri, 13 Mar 2026 23:28:00 +0000
Message-ID: <463720.rc2934194498@nixpkgs.nixlore.dev>
In-Reply-To: <463720.rc2716378403@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev> <463720.rc2716378403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#discussion_r2934194498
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

I've explicitly set `TARGET_TRIPLE` to `stdenv.system` (`wasm32-wasi`), since that is what version 27 of wasilibc is using: https://github.com/WebAssembly/wasi-libc/blob/wasi-sdk-27/Makefile#L50

In version 31 (current latest), `wasm32-wasip1` is the default instead (even though they are equivalent), so whenever we update to that version we can revisit this. https://github.com/WebAssembly/wasi-libc/blob/wasi-sdk-31/CMakeLists.txt#L39
They are now using CMake btw, so the derivation will need quite a few changes.
Also keep in mind that `TARGET_TRIPLE` is version 27 does not actually allow building `wasm-wasip2` if we wanted, we'd need to set `WASI_SNAPSHOT` for that. This is not an issue in version 31 anymore.

I am now creating symlinks `lib/wasm32-wasip1` and `lib/wasm32-wasi` pointing to `lib`. Not sure if this "cycle" will cause issues.
