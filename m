From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zlib: use default configure script on windows
Date: Thu, 07 Aug 2025 16:01:37 +0000
Message-ID: <428871.rc2260773615@nixpkgs.nixlore.dev>
In-Reply-To: <428871.rc2234576028@nixpkgs.nixlore.dev>
References: <428871@nixpkgs.nixlore.dev> <428871.rc2234576028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428871#discussion_r2260773615
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -105,7 +107,8 @@ stdenv.mkDerivation (finalAttrs: {
>      # Non-typical naming confuses libtool which then refuses to use zlib's DLL
>      # in some cases, e.g. when compiling libpng.
>      + lib.optionalString (stdenv.hostPlatform.isMinGW && shared) ''
> -      ln -s zlib1.dll $out/bin/libz.dll
> +      mkdir -p $out/bin
> +      mv $out/lib/*.dll* $out/bin

DLLs properly belong in the `bin/` folder on Windows targets. This is because Windows has an extremely limited search path for loading dynamic libraries, but it will always look in the same directory alongside the executing binary. Therefore, the DLLs do not belong in `$out/lib` but instead belong in `$out/bin`. This has been established practice for the MinGW packages due to the limitations in Windows search paths and it is how every other package in `pkgsCross.mingwW64` handles it, it's how autotools handles it, it's how CMake handles it. The final target's `$out/bin` when building a `.exe` gets the dependency and transitive dependency DLL files symlinked into place because there is no equivalent to setting LD paths for Windows. There simply is no precedent anywhere else, including in other nixpkgs Windows targets, for putting the DLL file in `lib/`. It doesn't belong there. It is not a linker-related file, it is a binary executable on Windows.

Stub libraries and fully static libraries end up in `lib/` because they are used at link time but are not necessary to distribute alongside binary files unless you are intentionally distributing build products to enable a downstream dev environment. They could live in `$dev/lib` or `$out/lib` depending on the purpose of the parent package, but that's a moot discussion here.

The only reason this difference is exposed here is because zlib has a custom, hand-rolled build system instead of using something like autotools. This change is just maintaining how the library **already** works, but enabling it to be built for Windows with LLVM compilers. This move is not introducing anything new or altering existing behavior. Here is the current output of building `pkgsCross.mingwW64.zlib` without this patch:

https://github.com/user-attachments/assets/f1a3c9dc-40a8-4685-b6a8-ab69ec17eee4

We really should put this information up in the packaging guidelines somewhere so it doesn't need to be reiterated on every pull request.
