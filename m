From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix static builds
Date: Mon, 15 Sep 2025 04:15:32 +0000
Message-ID: <443040.rc2347840501@nixpkgs.nixlore.dev>
In-Reply-To: <443040.rc2347778311@nixpkgs.nixlore.dev>
References: <443040@nixpkgs.nixlore.dev> <443040.rc2347778311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443040#discussion_r2347840501
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -109,9 +109,13 @@ stdenv.mkDerivation (
>        + lib.optionalString (enableShared && stdenv.hostPlatform.isWindows) ''
>          ln -s $out/lib/libunwind.dll.a $out/lib/libunwind_shared.dll.a
>        ''
> +      + lib.optionalString (doFakeLibgcc && !stdenv.hostPlatform.isWindows && enableShared) ''
> +        ln -s $out/lib/libunwind${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libgcc_s${stdenv.hostPlatform.extensions.sharedLibrary}
> +        ln -s $out/lib/libunwind${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/libgcc_s${stdenv.hostPlatform.extensions.sharedLibrary}.1
> +      ''
>        + lib.optionalString (doFakeLibgcc && !stdenv.hostPlatform.isWindows) ''

Isn’t this just going to produce clashing libraries in the environment that win based on the dependency order? That sounds like it’s more likely to break things than fix them?

If it’s not suitable as a `libgcc` by itself, we shouldn’t install it as one. The derivation that creates something that works as a `libgcc` can make it out of `libunwind`.

Aren’t we just reinventing `llvm-libgcc`, which already has the relevant linker script incantations?
