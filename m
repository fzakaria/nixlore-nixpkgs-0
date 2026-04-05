From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: 8.4.1.25072401 -> 8.5.2.26010301-unstable-2026-03-27; add ulysseszhan as maintainer
Date: Sun, 05 Apr 2026 10:49:56 +0000
Message-ID: <504002.rc3036712681@nixpkgs.nixlore.dev>
In-Reply-To: <504002.patch.36837cc62c93@nixpkgs.nixlore.dev>
References: <504002@nixpkgs.nixlore.dev> <504002.patch.36837cc62c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504002#discussion_r3036712681
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -50,86 +113,157 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # fix write_target looking for wrong file locations when launcher creates new project
> +    # https://github.com/renpy/renpy/pull/6978
> +    ./new-project-prefix.patch
> +  ];
>  
>    postPatch = ''
> +    # use nix out path instead of python var `renpy_base` to avoid problems with distributed renpy
> +    substituteInPlace renpy/script.py --replace-fail "@systemRenpy@" "$out/share/renpy"

You can use `replaceVars` to replace it directly in the patch file, for example see https://github.com/NixOS/nixpkgs/blob/bcd464ccd2a1a7cd09aa2f8d4ffba83b761b1d0e/pkgs/by-name/si/signal-desktop/package.nix#L123-L127
