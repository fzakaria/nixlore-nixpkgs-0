From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Sun, 03 May 2026 10:42:42 +0000
Message-ID: <502579.rc3177985779@nixpkgs.nixlore.dev>
In-Reply-To: <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev> <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579#discussion_r3177985779
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -663,6 +664,10 @@ let
>        + lib.optionalString (env ? NIX_CFLAGS_COMPILE) (" " + env.NIX_CFLAGS_COMPILE);
>    };
>  
> +  # Do not use escapeShellArgs because flags can contain $var
> +  # that actually need to be expanded in the bash code
> +  toBashArray = flags: "(${concatStringsSep " " (map (f: ''"${f}"'') flags)})";
> +

This whole thing looks like it hacks its way towards somehow supporting structuredAttrs, but does not look like a proper solution. I guess this needs more exploration of the space of solutions. For example, I do question why we need to pass `$var` from nix code to bash - that seems just wrong.
