From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.{eio-ssl,piaf}: fix build
Date: Fri, 07 Aug 2026 16:26:30 +0000
Message-ID: <550157.rc3737230852@nixpkgs.nixlore.dev>
In-Reply-To: <550157.rc3736739582@nixpkgs.nixlore.dev>
References: <550157@nixpkgs.nixlore.dev> <550157.rc3736739582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550157#discussion_r3737230852
X-GitHub-Login: vbgl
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

I’m not sure I understand your question: the fact that the patches have been merged upstream is a good sign that they are correct and trustworthy, isn’t it?
