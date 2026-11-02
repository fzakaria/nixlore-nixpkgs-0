From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: remove references from --version outputs to reduce closure size
Date: Mon, 02 Nov 2026 14:24:47 +0000
Message-ID: <582120.rc4443521760@nixpkgs.nixlore.dev>
In-Reply-To: <582120.rc4443286106@nixpkgs.nixlore.dev>
References: <582120@nixpkgs.nixlore.dev> <582120.rc4443286106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582120#discussion_r4443521760
X-GitHub-Login: rnhmjoj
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

I would just unset `PDNS_CONFIG_ARGS`, since it doesn't really provide anything useful with Nix. If you want to see how the package was configured you just use `nix log`.
