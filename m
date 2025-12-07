From: "bubylou" <bubylou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Sun, 07 Dec 2025 22:11:20 +0000
Message-ID: <445260.rc2596645086@nixpkgs.nixlore.dev>
In-Reply-To: <445260.rc2370293125@nixpkgs.nixlore.dev>
References: <445260@nixpkgs.nixlore.dev> <445260.rc2370293125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445260#discussion_r2596645086
X-GitHub-Login: bubylou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/lldap.nix b/nixos/modules/services/databases/lldap.nix
> @@ -8,23 +8,59 @@
> [...]
> +      type = with types; attrsOf path;
>        default = { };
>        example = {
> -        LLDAP_JWT_SECRET_FILE = "/run/lldap/jwt_secret";
> -        LLDAP_LDAP_USER_PASS_FILE = "/run/lldap/user_password";
> +        LLDAP_JWT_SECRET_FILE = "/run/secrets/lldap-jwt-secret";
> +        LLDAP_LDAP_USER_PASS_FILE = "/run/secrets/lldap-admin-password";
> +        LLDAP_SMTP_OPTIONS__PASSWORD_FILE = "/run/secrets/smtp-password";

I've seen this similar setup of using the existing environment variable names for systemd credentials on a couple of nix services. I know of [acme](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/security/acme/default.nix#L763) and [renovate](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/misc/renovate.nix#L53) to name a few. I have no preference on the naming scheme personally but I did run into the permission issue this is addressing and was able to temporarily work around.
