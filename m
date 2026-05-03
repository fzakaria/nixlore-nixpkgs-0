From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Sun, 03 May 2026 19:18:19 +0000
Message-ID: <502579.rc3178629019@nixpkgs.nixlore.dev>
In-Reply-To: <502579.rc3177985779@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev> <502579.rc3177985779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579#discussion_r3178629019
X-GitHub-Login: SFrijters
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

Ok. Thanks for taking a look. One of the reasons I poked this PR is that I expect that I will have little time for nixpkgs in the coming months, so if further exploration is needed I'll leave the third attempt to someone else.

I'll keep the branch around for private use or for someone to pick up later since it is functional up to a point - it allows me to build my own systems with structuredAttrs at least.
