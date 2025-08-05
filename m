From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.services.default: init
Date: Tue, 05 Aug 2025 12:01:27 +0000
Message-ID: <430490.rc2254135238@nixpkgs.nixlore.dev>
In-Reply-To: <430490.patch.04b4c3cd17d9@nixpkgs.nixlore.dev>
References: <430490@nixpkgs.nixlore.dev> <430490.patch.04b4c3cd17d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430490#discussion_r2254135238
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -387,6 +387,10 @@ let
>                in
>                php;
>              inherit ztsSupport;
> +
> +            services.default = {
> +              imports = [ ./service.nix ];
> +            };

It'd be weird for the `php81.services.default` (an older release) to have the current `php` as its default.
```suggestion
              php-fpm.package = lib.mkDefault finalAttrs.finalPackage;
            };
```

`finalAttrs` can be acquired as `mkDerivation (finalAttrs: ...)` above.
