From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: use env vars instead of config file
Date: Wed, 01 Oct 2025 14:45:32 +0000
Message-ID: <445176.rc2394880673@nixpkgs.nixlore.dev>
In-Reply-To: <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
References: <445176@nixpkgs.nixlore.dev> <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2394880673
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -34,33 +39,62 @@ in
> [...]
>    config = lib.mkIf cfg.enable {
> -    services.n8n.settings = {
> +    warnings =
> +      lib.optional (cfg.settings != { }) ''
> +        services.n8n.settings is deprecated, please use services.n8n.environment instead.
> +      ''
> +      ++ lib.optional (cfg.webhookUrl != "") ''
> +        services.n8n.webhookUrl is deprecated, please use services.n8n.environment.WEBHOOK_URL instead.

Use `mkRemovedOption` instead.
