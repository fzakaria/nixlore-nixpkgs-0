From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradient: init at 2.0.0, gradient-cli: init at 2.0.0, nixos/gradient: init module
Date: Mon, 06 Apr 2026 12:47:12 +0000
Message-ID: <506976.rc3039507280@nixpkgs.nixlore.dev>
In-Reply-To: <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
References: <506976@nixpkgs.nixlore.dev> <506976.patch.fc57f2fb5111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506976#discussion_r3039507280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gradient/default.nix b/nixos/modules/services/continuous-integration/gradient/default.nix
> @@ -0,0 +1,411 @@
> [...]
> +        default = "postgresql://localhost/gradient?host=/run/postgresql";
> +      };
> +
> +      databaseUrlFile = lib.mkOption {
> +        description = "URL-file of the database to use.";
> +        type = lib.types.path;
> +        default = toString (pkgs.writeText "database_url" cfg.databaseUrl);
> +        defaultText = lib.literalExpression "toString (pkgs.writeText \"database_url\" config.services.gradient.databaseUrl);";

```suggestion
        default = pkgs.writeText "database_url" cfg.databaseUrl;
        defaultText = lib.literalExpression "pkgs.writeText \"database_url\" config.services.gradient.databaseUrl";
```
We do not want to throw away the store reference here.
