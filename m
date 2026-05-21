From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wealthfolio-server: init at 3.5.2, nixos/wealthfolio: init
Date: Thu, 21 May 2026 02:04:32 +0000
Message-ID: <522410.rc3278199963@nixpkgs.nixlore.dev>
In-Reply-To: <522410.patch.cdb61286b353@nixpkgs.nixlore.dev>
References: <522410@nixpkgs.nixlore.dev> <522410.patch.cdb61286b353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522410#discussion_r3278199963
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wealthfolio.nix b/nixos/modules/services/web-apps/wealthfolio.nix
> @@ -0,0 +1,184 @@
> [...]
> +          ${lib.optionalString (
> +            cfg.secretKeyFile != null
> +          ) "export WF_SECRET_KEY=$(<\"$CREDENTIALS_DIRECTORY/secret_key\")"}
> +          ${lib.optionalString (
> +            cfg.authPasswordHashFile != null
> +          ) "export WF_AUTH_PASSWORD_HASH=$(<\"$CREDENTIALS_DIRECTORY/auth_hash\")"}
> +
> +          exec ${cfg.package}/bin/wealthfolio-server

```suggestion
          exec ${lib.getExe cfg.package}
```

This allows the module to work even if the executable gets renamed for some reason (e.g. maybe setting `services.wealthfolio.package` to a fork)

(needs `mainProgram` to be set)
