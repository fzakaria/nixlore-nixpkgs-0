From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Mon, 29 Sep 2025 12:15:45 +0000
Message-ID: <445260.rc2387731216@nixpkgs.nixlore.dev>
In-Reply-To: <445260.rc2370293125@nixpkgs.nixlore.dev>
References: <445260@nixpkgs.nixlore.dev> <445260.rc2370293125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445260#discussion_r2387731216
X-GitHub-Login: sweenu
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

That's what I did at first but it increases complexity for those wanting to add credentials as they'll have to make sure they add the env variable as well, whereas the current way does both at once.
Let me know if you still think it's better.
