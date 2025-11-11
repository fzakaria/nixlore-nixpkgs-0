From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Tue, 11 Nov 2025 11:29:24 +0000
Message-ID: <460529.rc2513883260@nixpkgs.nixlore.dev>
In-Reply-To: <460529.patch.2718336490b5@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev> <460529.patch.2718336490b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#discussion_r2513883260
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -956,6 +971,142 @@ in
> [...]
> +          mail_smtppassword = lib.mkOption {
> +            type = lib.types.str;
> +            default = "";
> +            description = ''
> +              Do not use this option, use `mail_smtppasswordFile` instead to avoid putting the password into the world-readable nix store.
> +            '';
> +          };
> +          mail_smtppasswordFile = lib.mkOption {

I wouldn't do it like this, but either do `extraSecrets` (once https://github.com/NixOS/nixpkgs/pull/394136#issuecomment-3516415000 lands) or the current way to inject secrets (forgot the name of the option).
