From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/n8n: use env vars instead of config file
Date: Tue, 07 Oct 2025 13:47:37 +0000
Message-ID: <445176.rc2410704620@nixpkgs.nixlore.dev>
In-Reply-To: <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
References: <445176@nixpkgs.nixlore.dev> <445176.patch.f6a4509bfb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445176#discussion_r2410704620
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -19,47 +26,66 @@ in
> [...]
> +        Environment variables to pass to the n8n service.
> +        See <https://docs.n8n.io/hosting/configuration/environment-variables/> for available options.
>        '';
> +      type = lib.types.submodule {
> +        freeformType = with lib.types; attrsOf str;
> +        options = {
> +          GENERIC_TIMEZONE = lib.mkOption {
> +            type = with lib.types; nullOr str;

So an environment variable is simply not passed to systemd if it's set to `null`?
We should probably document this: https://search.nixos.org/options?channel=unstable&show=systemd.services.%3Cname%3E.environment
