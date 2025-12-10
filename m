From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Wed, 10 Dec 2025 17:55:08 +0000
Message-ID: <445260.rc2607667475@nixpkgs.nixlore.dev>
In-Reply-To: <445260.rc2370293125@nixpkgs.nixlore.dev>
References: <445260@nixpkgs.nixlore.dev> <445260.rc2370293125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445260#discussion_r2607667475
X-GitHub-Login: bendlas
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

Giving this another look (sorry for the delay):

So if I'm understanding this correctly, LoadCredentials only copies secret files to a location, accessible to the service, correct?

I feel we should target settings keys, instead of environment variables. Env vars are auto mapped to settings keys in lldap. Also, the settings keys can be documented, as we've already done for some secret files, like `ldap_user_pass_file` or `jwt_secret_file`. So I'd consider the settings keys the primary source.

As for enumerating instead of attrsOf, I won't insist on it, even though I'd prefer it, in order to make the module easier to use.
