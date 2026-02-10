From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.6.6-debian-binary for powerpc64le, too
Date: Tue, 10 Feb 2026 21:07:20 +0000
Message-ID: <489139.rc2790294172@nixpkgs.nixlore.dev>
In-Reply-To: <489139.patch.5775639b12ac@nixpkgs.nixlore.dev>
References: <489139@nixpkgs.nixlore.dev> <489139.patch.5775639b12ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489139#discussion_r2790294172
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -89,6 +90,14 @@ in
>    compiler = pkgs.lib.recurseIntoAttrs (
>      let
>        bb = pkgsBuildBuild.haskell;
> +
> +      # No bindist, "borrowing" the GHC from Debian
> +      useDebianBinaryOr =
> +        pkg:
> +        if lib.meta.availableOn stdenv.hostPlatform bb.packages.ghc966DebianBinary.ghc then

We allow targeting either ELF ABI version (ELFv1 or ELFv2) on glibc. The binary fetched from Debian is glibc ELFv1. `lib.meta.availableOn` does not care about the ELF ABI, hence the check for `isAbiElfv1`.

```
nix-instantiate --eval --strict --expr 'with import ./. { crossSystem = "powerpc64-unknown-linux-gnuabielfv2"; }; lib.meta.availableOn stdenv.hostPlatform haskell.compiler.ghc966DebianBinary'
true
```

The `patchelf` call to set the interpreter would link the ELFv1 binary to the ELFv2 interpreter, which will likely not be a functional combination.
