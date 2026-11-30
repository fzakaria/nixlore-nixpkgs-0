From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Mon, 30 Nov 2026 13:57:37 +0000
Message-ID: <552103.rc4740168285@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4740168285
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,449 @@
> [...]
> +            ];
> +          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
> +          LoadCredential =
> +            let
> +              # default credentials for the admin user, might be overridden by an explicitly configured cred in cfg.credentials
> +              adminCreds = lib.optionalAttrs cfg.admin.enable { "${cfg.admin.username}" = cfg.admin.username; };
> +            in
> +            lib.mapAttrsToList (key: value: "${key}:${value}") (adminCreds // cfg.credentials);

```suggestion
          LoadCredential =
            let
              # default credentials for the admin user, might be overridden by an explicitly configured cred in cfg.credentials
              adminCreds = lib.optionalAttrs cfg.admin.enable { "${cfg.admin.username}" = cfg.admin.username; };
            in
            lib.mapAttrsToList (key: value: "${key}:${value}") (adminCreds // cfg.credentials);
          RefreshOnReload = "credentials";
```
