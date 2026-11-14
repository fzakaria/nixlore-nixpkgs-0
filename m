From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: fix GMP_jll and stdlib pkgimages on Darwin
Date: Sat, 14 Nov 2026 01:33:53 +0000
Message-ID: <583108.rc4570599311@nixpkgs.nixlore.dev>
In-Reply-To: <583108.rc4558600302@nixpkgs.nixlore.dev>
References: <583108@nixpkgs.nixlore.dev> <583108.rc4558600302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583108#discussion_r4570599311
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
> @@ -144,12 +144,25 @@ stdenv.mkDerivation rec {
> [...]
> +    # remove forbidden reference to $TMPDIR
> +    lib.optionalString stdenv.hostPlatform.isElf ''
> +      for file in libcurl.so libgmpxx.so libmpfr.so; do
> +        patchelf --shrink-rpath --allowed-rpath-prefixes ${builtins.storeDir} "$out/lib/julia/$file"
> +      done
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      # autoSignDarwinBinariesHook re-signs every Mach-O in $out, which rewrites the

Setting `darwinDontCodeSign` on the overall Julia derivation does not work, because of the following:

* Shared libraries on Apple Silicon get signed by the linker
* Julia's own build process does some binary patching on `libjulia.dylib` to rewrite some paths, which breaks the linker signature.
* So if we don't re-sign that particular library ourselves, Julia gets a SIGKILL from the OS when you try to start it due to trying to load an improperly signed dylib.

So I think we want to keep this targeted to the pkgimages as it is here.
