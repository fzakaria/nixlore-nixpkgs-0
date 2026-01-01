From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Thu, 01 Jan 2026 12:28:51 +0000
Message-ID: <460529.rc2656325659@nixpkgs.nixlore.dev>
In-Reply-To: <460529.rc2656210850@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev> <460529.rc2656210850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#discussion_r2656325659
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -390,6 +394,24 @@ in
> [...]
> +      default = { };
> +      description = ''
> +        Secret files to read into entries in `config.php`.
> +        This uses `nix_read_secret` and LoadCredential to read the contents of the file into the entry in `config.php`.
> +      '';
> +      example = lib.literalExpression ''
> +        {
> +          oidc_login_client_secret = "/run/secrets/nextcloud_oidc_secret";

Funny. I briefly considered using https://github.com/pulsejet/nextcloud-oidc-login because it's easier to configure but it still doesn't support Nextcloud 32:

* https://github.com/pulsejet/nextcloud-oidc-login/issues/319
* https://github.com/pulsejet/nextcloud-oidc-login/pull/321
