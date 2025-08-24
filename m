From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lldap-bootstrap: init 0.6.2, lldap: add ensure options
Date: Sun, 24 Aug 2025 20:24:55 +0000
Message-ID: <425923.rc2296795427@nixpkgs.nixlore.dev>
In-Reply-To: <425923.patch.0eb5341f77f3@nixpkgs.nixlore.dev>
References: <425923@nixpkgs.nixlore.dev> <425923.patch.0eb5341f77f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425923#discussion_r2296795427
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -169,6 +249,198 @@ in
> [...]
> +      defaultText = "config.services.lldap.settings.ldap_user_pass_file";
> +      default = cfg.settings.ldap_user_pass_file or null;
> +      description = ''
> +        Path to the file containing the password of an admin user with which to connect to the LLDAP service.
> +
> +        By default, it is the same as the password for the default admin user 'admin'.
> +        If using a password from another user, it must be managed manually.
> +      '';

Am I reading this right, that `ensureAdmin[Username,PasswordFile]` are the credentials, that the _bootstrap_ script itself uses to connect to lldap?
