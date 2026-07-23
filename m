From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] h2o: backport 2.3.0-rolling-2026-06-26 fixing CVE 2026-44452
Date: Thu, 23 Jul 2026 13:00:03 +0000
Message-ID: <544241.rc3638254279@nixpkgs.nixlore.dev>
In-Reply-To: <544241.patch.f01dd81226bc@nixpkgs.nixlore.dev>
References: <544241@nixpkgs.nixlore.dev> <544241.patch.f01dd81226bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544241#discussion_r3638254279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
> @@ -61,9 +63,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      zlib
>      wslay
> -  ];
> +  ]
> +  ++ lib.optional withBrotli brotli;
>  
>    cmakeFlags = [
> +    "-DWITH_BROTLI=${if withBrotli then "ON" else "OFF"}"

Please use the lib cmake helpers.
