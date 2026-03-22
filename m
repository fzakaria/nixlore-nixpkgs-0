From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Sun, 22 Mar 2026 20:12:14 +0000
Message-ID: <477313.rc2972019158@nixpkgs.nixlore.dev>
In-Reply-To: <477313.rc2971858689@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev> <477313.rc2971858689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#discussion_r2972019158
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -1,14 +1,19 @@
> [...]
> -  pari,
>    perl,
> +
> +  # static libraries
> +  pkgsStatic,
> +  gmpStatic ? pkgsStatic.gmp,
> +  pariStatic_2_15,
>  }:

I moved the call to `overrideAttrs` inside `pkgs/development/python-modules/cypari/default.nix` but kept the `pariStatic_2_15` `callPackage` argument.
