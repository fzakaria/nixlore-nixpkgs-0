From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: use env vars instead of config file
Date: Mon, 06 Oct 2025 15:02:51 +0000
Message-ID: <445176.rc2406861064@nixpkgs.nixlore.dev>
In-Reply-To: <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
References: <445176@nixpkgs.nixlore.dev> <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2406861064
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -19,47 +26,67 @@ in
> [...]
>        description = ''
> -        WEBHOOK_URL for n8n, in case we're running behind a reverse proxy.
> -        This cannot be set through configuration and must reside in an environment variable.
> +        Environment variables to pass to the n8n service.
> +        See <https://docs.n8n.io/hosting/configuration/environment-variables/> for available options.
>        '';
> +      type = lib.types.submodule (
> +        { config, ... }:

```suggestion
      type = lib.types.submodule
```
