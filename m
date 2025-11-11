From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Tue, 11 Nov 2025 11:25:58 +0000
Message-ID: <460529.rc2513870121@nixpkgs.nixlore.dev>
In-Reply-To: <460529.patch.2718336490b5@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev> <460529.patch.2718336490b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#discussion_r2513870121
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -956,6 +971,142 @@ in
> [...]
> +          mail_smtpname = lib.mkOption {
> +            type = lib.types.str;
> +            default = "";
> +            description = ''
> +              This depends on `mail_smtpauth`. Specify the username for authenticating to the SMTP server.
> +            '';
> +          };
> +          mail_smtppassword = lib.mkOption {

Wouldn't it make sense to just not expose this option and assert on `cfg.settings?mail_smtppassword`?
You could also save the hacky filterAttrs (I assume that's part of what you're not happy about), see my comment below.
