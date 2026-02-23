From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: breakfix for cgo flag issue in 25.11-release
Date: Mon, 23 Feb 2026 19:41:01 +0000
Message-ID: <493362.rc2842726810@nixpkgs.nixlore.dev>
In-Reply-To: <493362.rc2842646083@nixpkgs.nixlore.dev>
References: <493362@nixpkgs.nixlore.dev> <493362.rc2842646083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493362#discussion_r2842726810
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navidrome/package.nix b/pkgs/by-name/na/navidrome/package.nix
> @@ -60,7 +60,12 @@ buildGoModule (finalAttrs: {
> [...]
>    ];
>  
> -  CGO_CFLAGS = lib.optionals stdenv.cc.isGNU [ "-Wno-return-local-addr" ];
> +  env = lib.optionalAttrs stdenv.cc.isGNU {
> +    CGO_CFLAGS = toString [ "-Wno-return-local-addr" ];
> +    # Workaround for https://github.com/golang/go/issues/77387
> +    # Remove when go1.25.8 has been merged into release-25.11
> +    CGO_CFLAGS_ALLOW="--define-prefix";

🤦🏻 my integration that runs treefmt is broken, guess this is as good of a way as any to find out.
