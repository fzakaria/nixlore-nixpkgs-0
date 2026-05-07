From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Thu, 07 May 2026 08:46:34 +0000
Message-ID: <490587.rc3200094999@nixpkgs.nixlore.dev>
In-Reply-To: <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3200094999
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -619,6 +629,31 @@ in
> [...]
>  
>    config = mkIf cfg.enable {
> +    warnings = optionals (cfg.config ? lovelace.mode) [
> +      ''
> +        services.home-assistant.config.lovelace.mode is deprecated and will be
> +        removed in a future release. Home Assistant 2026.8 removes the legacy
> +        top-level `lovelace: mode: yaml` option.
> +

renames, not removes?
