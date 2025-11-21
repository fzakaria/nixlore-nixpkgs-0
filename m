From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Fri, 21 Nov 2025 14:47:08 +0000
Message-ID: <460529.rc2550002687@nixpkgs.nixlore.dev>
In-Reply-To: <460529.rc2549752201@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev> <460529.rc2549752201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#discussion_r2550002687
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -978,6 +978,126 @@ in
> [...]
> +              Use the string null to send no mails (disable mail delivery). This can be useful if mails should be sent via APIs and rendering messages is not necessary.
> +            '';
> +          };
> +          mail_smtphost = lib.mkOption {
> +            type = lib.types.str;
> +            default = "127.0.0.1";
> +            description = ''
> +              This depends on `mail_smtpmode`. Specify the IP address of your mail server host. This may contain multiple hosts separated by a semicolon. If you need to specify the port number, append it to the IP address separated by a colon, like this: `127.0.0.1:24`.

TBH I have no idea, this is just copied from the sample config docs. I suppose the mail_smtpport would act as a default and with the colon it would be possible to override it for each server.
