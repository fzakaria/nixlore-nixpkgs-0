From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lldap: use systemd's LoadCredential for secrets
Date: Sat, 27 Dec 2025 14:21:26 +0000
Message-ID: <445260.rc2649160537@nixpkgs.nixlore.dev>
In-Reply-To: <445260.rc2370293125@nixpkgs.nixlore.dev>
References: <445260@nixpkgs.nixlore.dev> <445260.rc2370293125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445260#discussion_r2649160537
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

> What about handling it in a graceful way like I suggest for n8n here: https://github.com/NixOS/nixpkgs/pull/460626/changes
> 
> If the env variable finishes with "_FILE", it is automatically loaded through systemd's credentials ?

In the end I opened another PR with this way of doing it: https://github.com/NixOS/nixpkgs/pull/474559

I think it's better, hiding the complexity.
