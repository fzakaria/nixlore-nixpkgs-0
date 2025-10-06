From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: use env vars instead of config file
Date: Mon, 06 Oct 2025 22:42:26 +0000
Message-ID: <445176.rc2408875451@nixpkgs.nixlore.dev>
In-Reply-To: <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
References: <445176@nixpkgs.nixlore.dev> <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2408875451
X-GitHub-Login: gepbird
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

What about leave this option unset/null instead of hard coding n8n's default?
```suggestion
              if (config.time.timeZone != null)
```
