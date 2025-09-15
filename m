From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: fix static builds
Date: Mon, 15 Sep 2025 04:22:36 +0000
Message-ID: <443040.rc2347845418@nixpkgs.nixlore.dev>
In-Reply-To: <443040.rc2347778311@nixpkgs.nixlore.dev>
References: <443040@nixpkgs.nixlore.dev> <443040.rc2347778311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443040#discussion_r2347845418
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

> Probably but it was already doing that.

I don’t think so? `compiler-rt` produces a `libgcc.a` and `libunwind` produces a `libgcc_s.so`. Those are different things. This PR would make them clash.

> Yes but at least this works when `llvm-libgcc` doesn't when I've tried packaging it.

It’d probably be easier to figure out what the issues are if you could put up a draft PR for that work. At least, creating intermediate artefacts with the same name as the built product seems confusing and like it will only create issues, if the plan is to combine them in another derivation, even if we’re diverging from upstream on that part.
