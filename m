From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: document settings related to passwords and secrets
Date: Tue, 22 Jul 2025 18:41:10 +0000
Message-ID: <425912.rc2223494210@nixpkgs.nixlore.dev>
In-Reply-To: <425912.rc2223321775@nixpkgs.nixlore.dev>
References: <425912@nixpkgs.nixlore.dev> <425912.rc2223321775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425912#discussion_r2223494210
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -102,12 +102,66 @@ in
> [...]
> +          cfg.settings.ldap_user_pass_file == "" || cfg.settings.force_ldap_user_pass_reset != false;
> +        message = ''
> +          The default admin password is set declaratively with `ldap_user_pass_file` option but the `force_ldap_user_pass_reset` is set to `false`.
> +          This means the admin password can be changed through the UI and will drift from the one defined in your nix config.
> +          Please set the `force_ldap_user_pass_reset` option to `true` or `"always"`.
> +        '';
> +      }
> +    ];

That makes total sense to me. The "next" PR https://github.com/NixOS/nixpkgs/pull/425923 which would be my final goal for LLDAP has it as a [warning](https://github.com/NixOS/nixpkgs/pull/425923/files#diff-e31cdba3cdd927f952d0783bc989ff1e86eb2eb35cc13f79469593a46a21cc70R425) or assertion depending on some options.
I'll switch it to a warning.
Maybe we should even have another option to avoid showing the warning? I've seen that in some modules. Like a "okay I know what I'm doing don't show the warning anymore" kind of option.
