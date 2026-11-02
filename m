From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: remove references from --version outputs to reduce closure size
Date: Mon, 02 Nov 2026 14:02:13 +0000
Message-ID: <582120.rc4443289434@nixpkgs.nixlore.dev>
In-Reply-To: <582120.rc4443286106@nixpkgs.nixlore.dev>
References: <582120@nixpkgs.nixlore.dev> <582120.rc4443286106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582120#discussion_r4443289434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
> @@ -61,6 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
>      "sysconfdir=/etc/pdns-recursor"
>    ];
>  
> +  postConfigure = ''
> +    sed -i config.h \
> +      -e "/PDNS_CONFIG_ARGS/ s|$NIX_STORE/[a-z0-9]\{32\}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g"

Also should we set disallowedReferences to avoid issues like this in the future?
