From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Thu, 22 Jan 2026 10:53:42 +0000
Message-ID: <463720.rc2716378403@nixpkgs.nixlore.dev>
In-Reply-To: <463720.patch.45e3996b16cb@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev> <463720.patch.45e3996b16cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#discussion_r2716378403
X-GitHub-Login: alyssais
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

Would there be any harm in just doing `ln -s $out/lib $out/lib/wasm32-wasip1` in wasilibc?  That way any package expecting such a structure would work.
