From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems, nixos/ldso, nix-ld, ld-audit-search-mod: use the expanded dynamic linker path
Date: Mon, 07 Dec 2026 03:21:30 +0000
Message-ID: <598019.rc4820533707@nixpkgs.nixlore.dev>
In-Reply-To: <598019.patch.ec64442b5f4b@nixpkgs.nixlore.dev>
References: <598019@nixpkgs.nixlore.dev> <598019.patch.ec64442b5f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598019#discussion_r4820533707
X-GitHub-Login: tejing1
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

Could you change the comment here to a nix expression that extracts the right string? It's just a note for humans, so it's fine if it uses IFD or something, but I want to keep that reminder in sync with the reality.
