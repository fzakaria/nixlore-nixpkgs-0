From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Fri, 10 Apr 2026 22:59:17 +0000
Message-ID: <500271.rc3067076372@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc3065267654@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc3065267654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3067076372
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +85,609 @@ let
> [...]
> +                  Configuration for the Passwd user database.
> +
> +                  See <https://doc.dovecot.org/latest/core/config/auth/databases/passwd.html>.
> +                '';
> +                type = nullOr (fixedSectionWith {
> +                  options = {
> +                    driver = mkOption {
> +                      default = if isPre24 then "passwd" else null;

It means it does not create an entry unless you set `"userdb passwd" = {};` (done later in the module when PAM is enabled), in which case it will fill it with these default values on 2.4.
