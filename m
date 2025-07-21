From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: document settings related to passwords and secrets
Date: Mon, 21 Jul 2025 21:28:46 +0000
Message-ID: <425912.rc2220386082@nixpkgs.nixlore.dev>
In-Reply-To: <425912.rc2219250391@nixpkgs.nixlore.dev>
References: <425912@nixpkgs.nixlore.dev> <425912.rc2219250391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425912#discussion_r2220386082
X-GitHub-Login: ibizaman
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

Agreed. Done this in rebased commit.
