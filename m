From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/services.dictd: init gcide at 0.54
Date: Sat, 26 Jul 2025 14:25:18 +0000
Message-ID: <427615.rc2233002638@nixpkgs.nixlore.dev>
In-Reply-To: <427615.rc2232152503@nixpkgs.nixlore.dev>
References: <427615@nixpkgs.nixlore.dev> <427615.rc2232152503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427615#discussion_r2233002638
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmaa/default.nix b/pkgs/by-name/li/libmaa/default.nix
> @@ -6,7 +6,7 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.3.2";
> +  version = "1.5.1";

Oof, my bad and I'll git that fixed forthwith!

---

Update 2025-07-26 01:39 UTC: Makefile somewhere/when between version `1.3.2` and `1.5.1` upstream seems to have broken the for `libmaa` 

```
error: builder for '/nix/store/rvy2c5x7r1gl6czxqrxapggjw6pjcrda-libmaa-1.5.1.drv' failed with exit code 2;
       last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/qsgxi8l2vvfk9szlqgkynrxwqm0kan09-libmaa-1.5.1.tar.gz
       > source root is libmaa-1.5.1
       > setting SOURCE_DATE_EPOCH to timestamp 1716996386 of file "libmaa-1.5.1/tests/string/stringtest.c"
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/p79bgyzmmmddi554ckwzbqlavbkw07zh-bash-5.2p37/bin/bash
       > Makefile:8: *** missing separator.  Stop.
       For full logs, run:
         nix log /nix/store/rvy2c5x7r1gl6czxqrxapggjw6pjcrda-libmaa-1.5.1.drv
```

If anyone wants to sort that out, the `sha256-OjDiXwOOmcRxUSVUVRZJDZkf46UFglzIMrGpVuMb9mk=` for version `1.5.1` seems to make the fetcher happy, but on my end I'm gonna have to revert version/hash updates and reduce changes to a move/rename :shrug:

On a somewhat related note I'd like to know if there's a _proper_ way of obtaining a hash without having to fail a rebuild, I found the `nix-prefetch-url` command;

```bash
nix-prefetch-url --type sha256 mirror://sourceforge/dict/libmaa-1.5.1.tar.gz
```

...  but that doesn't produce the same hash as what `fetchurl` desires.
