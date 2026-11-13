From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: fix GMP_jll and stdlib pkgimages on Darwin
Date: Fri, 13 Nov 2026 01:28:23 +0000
Message-ID: <583108.rc4558600302@nixpkgs.nixlore.dev>
In-Reply-To: <583108.patch.57c241ea03ff@nixpkgs.nixlore.dev>
References: <583108@nixpkgs.nixlore.dev> <583108.patch.57c241ea03ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583108#discussion_r4558600302
X-GitHub-Login: NickCao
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

Can we set `darwinDontCodeSign` to skip the hook entirely then?
