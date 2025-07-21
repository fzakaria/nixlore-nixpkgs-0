From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: document settings related to passwords and secrets
Date: Mon, 21 Jul 2025 13:40:31 +0000
Message-ID: <425912.rc2219250391@nixpkgs.nixlore.dev>
In-Reply-To: <425912.patch.3b7d45e30f3d@nixpkgs.nixlore.dev>
References: <425912@nixpkgs.nixlore.dev> <425912.patch.3b7d45e30f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425912#discussion_r2219250391
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -108,6 +149,29 @@ in
> [...]
> +        '';
> +      }
> +    ];
> +
> +    services.lldap.environment = {
> +      LLDAP_JWT_SECRET_FILE = lib.mkIf (cfg.jwtSecretFile != null) cfg.jwtSecretFile;
> +      LLDAP_LDAP_USER_PASS_FILE = lib.mkIf (cfg.adminPasswordFile != null) cfg.adminPasswordFile;
> +      LLDAP_FORCE_LDAP_USER_PASS_RESET =

All of these should already be supported in `config.services.lldap.settings`. IIRC, there is an auto-mapping from env vars prefixed with `LLDAP_` to the toml file https://github.com/lldap/lldap/blob/main/lldap_config.docker_template.toml
