From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.{eio-ssl,piaf}: fix build
Date: Mon, 10 Aug 2026 18:18:08 +0000
Message-ID: <550157.rc3752195896@nixpkgs.nixlore.dev>
In-Reply-To: <550157.rc3736739582@nixpkgs.nixlore.dev>
References: <550157@nixpkgs.nixlore.dev> <550157.rc3736739582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550157#discussion_r3752195896
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/eio-ssl/default.nix b/pkgs/development/ocaml-modules/eio-ssl/default.nix
> @@ -15,6 +16,13 @@ buildDunePackage (finalAttrs: {
> [...]
>  
> +  patches =
> +    # Compatibility with eio 1.4
> +    lib.optional (lib.versionAtLeast eio.version "1.4") (fetchpatch {
> +      url = "https://github.com/anmonteiro/eio-ssl/commit/8cf6bccd2c272445d1dc93eb1d65e965f95646d4.patch";
> +      hash = "sha256-NnwWDhr5H70EFVK+1/qbIA+srJHjxSvtWvakBXnrZMI=";
> +    });
> +

Look, I am just trying to understand why this route was chosen. This is not a blocking comment from my side, overall this looks good to me and can be merged. I am just trying to understand when we opt-in for just applying patches or following rules like the following, which would be applicable if we just bump the entire source: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning
