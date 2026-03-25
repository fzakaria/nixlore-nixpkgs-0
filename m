From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Wed, 25 Mar 2026 16:29:31 +0000
Message-ID: <500271.rc2989508640@nixpkgs.nixlore.dev>
In-Reply-To: <500271.rc2989322354@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.rc2989322354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r2989508640
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -670,12 +802,14 @@ in
>          group = cfg.group;
>        };
>      }
> -    // optionalAttrs (cfg.createMailUser && cfg.mailUser != null) {
> -      ${cfg.mailUser} = {
> +    // optionalAttrs (cfg.settings.mail_uid or null != null && cfg.createMailUser) {
> +      ${cfg.settings.mail_uid} = {

Yeah, that's what that is. The mail_uid setting has the string name (blame Dovecot lol).
