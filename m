From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Thu, 07 May 2026 08:49:35 +0000
Message-ID: <490587.rc3200113749@nixpkgs.nixlore.dev>
In-Reply-To: <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3200113749
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -428,21 +430,50 @@ in
> [...]
> +                  `config.lovelace.dashboards.<name>`.
> +
> +                  See <https://www.home-assistant.io/lovelace/dashboards/> for details.
> +                '';
> +              };
> +
> +              resource_mode = mkOption {
> +                type = types.nullOr (types.enum [ "yaml" ]);

Is preventing users from setting it to `storage` (the default, probably same as `null`) intentional?

https://www.home-assistant.io/dashboards/dashboards/#resource_mode
