From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 25 Mar 2026 10:56:39 +0000
Message-ID: <500271.rc2987398804@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2987398804
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -624,36 +613,87 @@ in
> [...]
> +          sendmail_path = mkDefault "/run/wrappers/bin/sendmail";
> +          mail_plugin_dir = mkDefault "/run/current-system/sw/lib/dovecot/modules";
> +
> +          default_internal_user = mkDefault cfg.user;
> +          default_internal_group = mkDefault cfg.group;
> +
> +          maildir_copy_with_hardlinks = mkDefault true;
> +          pop3_uidl_format = if !isPre24 then mkDefault "%{uidvalidity}%{uid}" else mkDefault "%08Xv%08Xu";

How about dropping pop3_uidl_format for 2.4? There's already what seems to me like a reasonable default for both versions (though I'd keep it for 2.3 for compatibility since notably it's different)

I don't know if this can be safely changed at any time fwiw, if it can then I'd just drop it now for both.

https://doc.dovecot.org/2.4.2/core/summaries/settings.html#pop3_uidl_format
https://doc.dovecot.org/2.3/settings/core/#core_setting-pop3_uidl_format
