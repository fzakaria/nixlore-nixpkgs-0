From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Fri, 02 Jan 2026 18:34:08 +0000
Message-ID: <474559.rc2658214749@nixpkgs.nixlore.dev>
In-Reply-To: <474559.patch.6194718fbf6b@nixpkgs.nixlore.dev>
References: <474559@nixpkgs.nixlore.dev> <474559.patch.6194718fbf6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474559#discussion_r2658214749
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -8,6 +8,34 @@
> [...]
> +  ldapUserPassSources = lib.length (
> +    lib.filter (x: x) [
> +      ((cfg.environment.LLDAP_LDAP_USER_PASS or null) != null)
> +      ((cfg.environment.LLDAP_LDAP_USER_PASS_FILE or null) != null)
> +      ((cfg.settings.ldap_user_pass or null) != null)
> +      ((cfg.settings.ldap_user_pass_file or null) != null)
> +    ]
> +  );

IMO this would be clearer as:

```suggestion
  ldapUserPassSources = lib.count (x: x != null) [
    (cfg.environment.LLDAP_LDAP_USER_PASS or null)
    (cfg.environment.LLDAP_LDAP_USER_PASS_FILE or null)
    (cfg.settings.ldap_user_pass or null)
    (cfg.settings.ldap_user_pass_file or null)
  ];
```
