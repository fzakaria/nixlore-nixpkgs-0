From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Sun, 05 Apr 2026 11:57:02 +0000
Message-ID: <500271.rc3036776327@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc3036744777@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc3036744777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3036776327
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +85,656 @@ let
> [...]
> +
> +                  See <https://doc.dovecot.org/latest/core/config/mail_location.html#mail_driver>.
> +                '';
> +                type = nullOr str;
> +              };
> +
> +              mail_path = mkOption {
> +                default = if isPre24 then null else "/var/spool/mail/%{user}";

Yes, let's follow the upstream example.
