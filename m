From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Fri, 10 Apr 2026 15:38:53 +0000
Message-ID: <500271.rc3065267654@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3065267654
X-GitHub-Login: mweinelt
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

Remind me, what does `default = null` (L501) and `default = "password` (L510) result in?

Does that always create a `userdb passwd` in 2.4?
