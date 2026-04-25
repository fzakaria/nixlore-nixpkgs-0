From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tlsrpt: add organization name to sender address
Date: Sat, 25 Apr 2026 08:47:31 +0000
Message-ID: <513018.rc3141723091@nixpkgs.nixlore.dev>
In-Reply-To: <513018.patch.00cd69e6e94d@nixpkgs.nixlore.dev>
References: <513018@nixpkgs.nixlore.dev> <513018.patch.00cd69e6e94d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513018#discussion_r3141723091
X-GitHub-Login: mweinelt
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

At this point we should be defaulting to `lib.escapeShellArgs` to make our day easier.
