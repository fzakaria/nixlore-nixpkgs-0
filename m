From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Tue, 17 Mar 2026 01:14:09 +0000
Message-ID: <500271.rc2943832264@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc2943635601@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc2943635601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2943832264
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -624,37 +655,121 @@ in
> [...]
> +        });
> +
> +        mail_plugins = mkDefault "$mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}";
> +
> +        plugin = lib.mapAttrs (_: mkDefault) (
> +          optionalAttrs (cfg.imapsieve.mailbox != [ ]) imapSieveMailboxSettings
> +          // optionalAttrs (cfg.sieve.scripts != { }) sieveScriptSettings
> +          // optionalAttrs (cfg.sieve.plugins != [ ]) { "sieve_plugins" = sievePlugins; }

Good catch, I don't think this is intended. I hope I can re-do this in a better way, I did want to clean this up anyway.
