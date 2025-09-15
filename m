From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix static builds
Date: Mon, 15 Sep 2025 02:50:57 +0000
Message-ID: <443040.rc2347778159@nixpkgs.nixlore.dev>
In-Reply-To: <443040.patch.5f30a08c6745@nixpkgs.nixlore.dev>
References: <443040@nixpkgs.nixlore.dev> <443040.patch.5f30a08c6745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443040#discussion_r2347778159
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -109,9 +109,13 @@ stdenv.mkDerivation (
> [...]
> +        ln -s $out/lib/libunwind${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libgcc_s${stdenv.hostPlatform.extensions.sharedLibrary}
> +        ln -s $out/lib/libunwind${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libgcc_s${stdenv.hostPlatform.extensions.sharedLibrary}.1
> +      ''
>        + lib.optionalString (doFakeLibgcc && !stdenv.hostPlatform.isWindows) ''
> -        ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so
> -        ln -s $out/lib/libunwind.so $out/lib/libgcc_s.so.1
> +        ln -s $out/lib/libunwind${stdenv.hostPlatform.extensions.staticLibrary} $out/lib/libgcc${stdenv.hostPlatform.extensions.staticLibrary}
> +        ln -s $out/lib/libunwind${stdenv.hostPlatform.extensions.staticLibrary} $out/lib/libgcc${stdenv.hostPlatform.extensions.staticLibrary}.1

Static libraries don’t use SOVERSION suffixes.
