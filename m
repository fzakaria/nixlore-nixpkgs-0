From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems, nixos/ldso, nix-ld, ld-audit-search-mod: use the expanded dynamic linker path
Date: Mon, 07 Dec 2026 04:36:39 +0000
Message-ID: <598019.rc4820943167@nixpkgs.nixlore.dev>
In-Reply-To: <598019.rc4820533707@nixpkgs.nixlore.dev>
References: <598019@nixpkgs.nixlore.dev> <598019.rc4820533707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598019#discussion_r4820943167
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
> @@ -7,21 +7,41 @@
> [...]
> +        printf '%s' "$rules" > $out/lib/tmpfiles.d/ldso.conf
> +        substituteInPlace $out/lib/tmpfiles.d/ldso.conf --subst-var ldso
> +      '';
> 
>    # Hard-code to avoid creating another instance of nixpkgs. Also avoids eval errors in some cases.
>    libDir32 = "lib"; # pkgs.pkgsi686Linux.stdenv.hostPlatform.libDir
> -  ldsoBasename32 = "ld-linux.so.2"; # last (splitString "/" pkgs.pkgsi686Linux.stdenv.cc.bintools.dynamicLinker)
> +  ldsoBasename32 = if pkgs.stdenv.hostPlatform.isMusl then "ld-musl-i386.so.1" else "ld-linux.so.2"; # last (splitString "/" pkgs.pkgsi686Linux.stdenv.cc.bintools.dynamicLinker)

Done. I checked that it matches the real values: 
`x86_64-linux` -> `ld-linux.so.2`
`pkgsCross.musl32`->`ld-musl-i386.so.1`
