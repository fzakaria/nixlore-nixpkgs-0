From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: use env vars instead of config file
Date: Tue, 07 Oct 2025 12:54:53 +0000
Message-ID: <445176.rc2410537576@nixpkgs.nixlore.dev>
In-Reply-To: <445176.rc2408875451@nixpkgs.nixlore.dev>
References: <445176@nixpkgs.nixlore.dev> <445176.rc2408875451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2410537576
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -19,47 +26,70 @@ in
> [...]
> +      type = lib.types.submodule {
> +        freeformType = with lib.types; attrsOf str;
> +        options = {
> +          GENERIC_TIMEZONE = lib.mkOption {
> +            type = lib.types.str;
> +            default = if (config.time.timeZone != null) then config.time.timeZone else "America/New_York";
> +            defaultText = lib.literalExpression ''
> +              if config.time.timeZone

I thought allowing null would make environement have `GENERIC_TIMEZONE=null`. But it doesn't so changed it to the simpler `default = config.time.timeZone` 👍🏽
