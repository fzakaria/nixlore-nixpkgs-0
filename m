From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Thu, 07 May 2026 16:14:13 +0000
Message-ID: <490587.rc3202960117@nixpkgs.nixlore.dev>
In-Reply-To: <490587.rc3200113749@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.rc3200113749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3202960117
X-GitHub-Login: JamieMagee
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

Not intentional, thanks. I've widened the type to `enum [ "yaml" "storage" ]` so users can pick either, with a link to the upstream docs in the description. Default stays `null` unless `customLovelaceModules` is non-empty, in which case it flips to `"yaml"`.
