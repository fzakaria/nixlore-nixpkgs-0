From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: Add valkey as an alternative example
Date: Sun, 09 Nov 2025 19:51:07 +0000
Message-ID: <444567.rc2508290122@nixpkgs.nixlore.dev>
In-Reply-To: <444567.patch.4a40357552c8@nixpkgs.nixlore.dev>
References: <444567@nixpkgs.nixlore.dev> <444567.patch.4a40357552c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444567#discussion_r2508290122
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
> @@ -139,7 +139,12 @@ in
> [...]
>      services.redis = {
> -      package = lib.mkPackageOption pkgs "redis" { };
> +      package = lib.mkOption {
> +        types = lib.types.packages;
> +        default = pkgs.redis;
> +        example = lib.literralExpression "pkgs.valkey";
> +        description = "The redis package to use.";
> +      };

```suggestion
      package = lib.mkPackageOption {
        example = "pkgs.valkey";
      };
```
https://github.com/NixOS/nixpkgs/blob/951d49a3e3af459d1b6ce31ff10f18117cee7798/lib/options.nix#L272-L276

and pay attention to typos and CI checks
