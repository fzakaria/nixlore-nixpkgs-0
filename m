From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scholarsome: init at 1.2.0-unstable-2024-07-24, nixos/scholarsome: init
Date: Sun, 26 Jul 2026 21:20:47 +0000
Message-ID: <544112.rc3653457866@nixpkgs.nixlore.dev>
In-Reply-To: <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
References: <544112@nixpkgs.nixlore.dev> <544112.patch.c77e8c5dd768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544112#discussion_r3653457866
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/scholarsome.nix b/nixos/modules/services/web-apps/scholarsome.nix
> @@ -0,0 +1,273 @@
> [...]
> +          export REDIS_PASSWORD="$(cat $CREDENTIALS_DIRECTORY/redis-password)"
> +        ''}
> +        ${lib.getExe cfg.package}
> +      '';
> +
> +      serviceConfig = {
> +        EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
> +        LoadCredential = lib.optionalString (

```suggestion
        LoadCredential = lib.optional (
```

`optionalString` will produce an empty string if it evals false, which gets coerced into `[""]` here, and is invalid. You want to produce an empty list.
