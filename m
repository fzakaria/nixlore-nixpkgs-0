From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 25 Mar 2026 11:18:31 +0000
Message-ID: <500271.rc2987518480@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2987518480
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -624,36 +613,87 @@ in
> [...]
> +
> +          maildir_copy_with_hardlinks = mkDefault true;
> +          pop3_uidl_format = if !isPre24 then mkDefault "%{uidvalidity}%{uid}" else mkDefault "%08Xv%08Xu";
> +
> +          auth_mechanisms = mkDefault "plain login";
> +          "service auth" = {
> +            user = "root";
> +          };

This I'm just going to remove because the default is the dovecot user, less root is better. Looks like PAM should be fine without this since it uses auth-worker which already runs as root.

https://doc.dovecot.org/2.4.2/core/config/system_users.html#authentication-process-user
https://doc.dovecot.org/2.3/admin_manual/system_users_used_by_dovecot/#authentication-process-user
