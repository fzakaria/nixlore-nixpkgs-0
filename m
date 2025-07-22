From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: document settings related to passwords and secrets
Date: Tue, 22 Jul 2025 17:32:22 +0000
Message-ID: <425912.rc2223321775@nixpkgs.nixlore.dev>
In-Reply-To: <425912.patch.3b7d45e30f3d@nixpkgs.nixlore.dev>
References: <425912@nixpkgs.nixlore.dev> <425912.patch.3b7d45e30f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425912#discussion_r2223321775
X-GitHub-Login: bendlas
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

Wouldn't you know it, I ran into this exact assertion, when trying the patch ...

... so, thinking about it, I do appreciate the heads-up about this, and especially if one keeps ssh public keys in ldap (does lldap support that yet?), it could be critical to maintain system access. I'll probably change that in my config.

However, I'm not convinced, that there is absolutely no use case ever, for running with a password file, but no force reset (which is what we're saying with this assertion). After all, it's the default behavior in lldap, and if it really was such a no-go, then lldap should probably be changed to not allow it, or at least not default to it.

So I'd tend towards thinking that this assertion is overreach and should be downgraded to a warning.

What do you think?
