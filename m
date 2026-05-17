From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: move to pkgs/by-name
Date: Sun, 17 May 2026 10:59:20 +0000
Message-ID: <521223.rc3254505593@nixpkgs.nixlore.dev>
In-Reply-To: <521223.patch.4120acbf8703@nixpkgs.nixlore.dev>
References: <521223@nixpkgs.nixlore.dev> <521223.patch.4120acbf8703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521223#discussion_r3254505593
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6750,8 +6750,12 @@ with pkgs;
> [...]
> -  mbedtls = callPackage ../development/libraries/mbedtls/3.nix { };
> -  mbedtls_4 = callPackage ../development/libraries/mbedtls/4.nix { };
> +  inherit
> +    ({
> +      mbedtls_4 = callPackage ../by-name/mb/mbedtls/4.nix { };
> +    })
> +    mbedtls_4
> +    ;

As discussed here https://github.com/NixOS/nixpkgs/pull/517450#pullrequestreview-4304528187 this is to satisfy nixpkgs-vet
