From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: enable __structuredAttrs
Date: Sun, 17 May 2026 00:04:42 +0000
Message-ID: <517450.rc3253761056@nixpkgs.nixlore.dev>
In-Reply-To: <517450@nixpkgs.nixlore.dev>
References: <517450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517450#discussion_r3253761056
X-GitHub-Login: mdaniels5757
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

Why not

```suggestion
  mbedtls_4 = callPackage ../by-name/mb/mbedtls/4.nix { };
```
?
