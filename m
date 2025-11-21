From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Fri, 21 Nov 2025 13:22:36 +0000
Message-ID: <460529.rc2549750183@nixpkgs.nixlore.dev>
In-Reply-To: <460529.patch.2718336490b5@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev> <460529.patch.2718336490b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#discussion_r2549750183
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -978,6 +978,126 @@ in
> [...]
> +              "qmail"
> +              "null" # Yes, this is really a string null and not null.
> +            ];
> +            default = "smtp";
> +            description = ''
> +              Which mode to use for sending mail.
> +              If you are using local or remote SMTP, set this to `smtp`.
> +              For the `sendmail` option, you need an installed and working email system on the server, with `/usr/sbin/sendmail` installed on your Unix system.

Please make this nixos-specific, there's no `/usr/sbin` here. Perhaps just say "with your local `sendmail`-installation`.
