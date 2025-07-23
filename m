From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: document settings related to passwords and secrets
Date: Wed, 23 Jul 2025 07:15:43 +0000
Message-ID: <425912.rc2224630314@nixpkgs.nixlore.dev>
In-Reply-To: <425912.patch.3b7d45e30f3d@nixpkgs.nixlore.dev>
References: <425912@nixpkgs.nixlore.dev> <425912.patch.3b7d45e30f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425912#discussion_r2224630314
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -102,12 +102,81 @@ in
> [...]
> +          && cfg.settings.force_ldap_user_pass_reset == false
> +          && cfg.silenceForceUserPassResetWarning == false
> +        )
> +        [
> +          ''
> +            The default admin password is set declaratively with `ldap_user_pass_file` option but the `force_ldap_user_pass_reset` is set to `false`.
> +            This means the admin password can be changed through the UI and will drift from the one defined in your nix config.
> +            Either set the `force_ldap_user_pass_reset` option to `true` or `"always"` or silence this warning by setting `silenceForceUserPassResetWarning` to `true`.

Right now, the error message makes it hard to know that it came from lldap:

```console
evaluation warning: The default admin password is set declaratively with `ldap_user_pass_file` option but the `force_ldap_user_pass_reset` is set to `false`.
                    This means the admin password can be changed through the UI and will drift from the one defined in your nix config.
                    Either set the `force_ldap_user_pass_reset` option to `true` or `"always"` or silence this warning by setting `silenceForceUserPassResetWarning` to `true`.
```

Some rewordings to mention lldap and maybe to distinguish between settings (lldap) and options (nixos)?

```suggestion
            lldap: The default admin password is declared with the setting `ldap_user_pass_file`, but `force_ldap_user_pass_reset` is set to `false`.
            This means the admin password can be changed through the UI and will drift from the one defined in your nix config.
            Either set `force_ldap_user_pass_reset` to `"always"` (or `true`), or silence this warning by setting the option `services.lldap.silenceForceUserPassResetWarning` to `true`.
```
