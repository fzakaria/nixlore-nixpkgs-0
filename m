From: "BLohner" <BLohner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlsrpt: add organization name to sender address
Date: Mon, 27 Apr 2026 10:10:47 +0000
Message-ID: <513018.rc3146471462@nixpkgs.nixlore.dev>
In-Reply-To: <513018.rc3141723091@nixpkgs.nixlore.dev>
References: <513018@nixpkgs.nixlore.dev> <513018.rc3141723091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513018#discussion_r3146471462
X-GitHub-Login: BLohner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/tlsrpt.nix b/nixos/modules/services/mail/tlsrpt.nix
> @@ -244,12 +244,12 @@ in
> [...]
> +                  "/run/wrappers/bin/sendmail -i -t -f '\"${cfg.reportd.settings.organization_name}\" <${cfg.reportd.settings.sender_address}>'"
>                  else
>                    null;
>                defaultText = lib.literalExpression ''
>                  if config.services.postfix.enable && config.services.postfix.setSendmail then
> -                  "/run/wrappers/bin/sendmail -i -t -f $${cfg.reportd.settings.sender_address}"
> +                  "/run/wrappers/bin/sendmail -i -t -f '\"$${cfg.reportd.settings.organization_name}\" <$${cfg.reportd.settings.sender_address}>'"
>                  else

Why do you want to use the `-f` option to sendmail in the first place?
Shouldn´t it just use the `From:` header from the email?
