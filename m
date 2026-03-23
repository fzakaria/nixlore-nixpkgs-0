From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Mon, 23 Mar 2026 12:54:17 +0000
Message-ID: <500271.rc2974857057@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2974857057
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -624,36 +564,56 @@ in
> [...]
> +          });
> +
> +          userdb = mkIf cfg.enablePAM (mkDefault {
> +            driver = "passwd";
> +          });
> +
> +          mail_plugins = mkDefault "$mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}";
> +

None of the values in these settings are inspectable.

The best practice is to not reconfigure the module from within `config` but instead create options on top of the freeform settings attribute.
