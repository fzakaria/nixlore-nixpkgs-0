From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fprintd: Add separate enablePam option to fprintd service
Date: Wed, 24 Jun 2026 03:31:04 +0000
Message-ID: <533026.rc3464346613@nixpkgs.nixlore.dev>
In-Reply-To: <533026.patch.49521b50d7f1@nixpkgs.nixlore.dev>
References: <533026@nixpkgs.nixlore.dev> <533026.patch.49521b50d7f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533026#discussion_r3464346613
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -375,12 +388,21 @@ let
> [...]
>  
>          fprintAuth = lib.mkOption {
> -          default = config.services.fprintd.enable;
> -          defaultText = lib.literalExpression "config.services.fprintd.enable";
> +          default =
> +            config.services.fprintd.defaultPamAuth == "enabled"
> +            || (config.services.fprintd.defaultPamAuth == "attention" && cfg.userAttention);
> +          defaultText = lib.literalExpression "config.services.fprintd.defaultPamAuth == \"enabled\" || (config.services.fprintd.defaultPamAuth == \"attention\" && config.security.pam.${cfg.name}.userAttention)";

Shouldn't this still be `false` when `config.services.fprintd.enable` is `false`, regardless of `defaultPamAuth`'s value?
