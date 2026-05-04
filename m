From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Mon, 04 May 2026 04:15:50 +0000
Message-ID: <490587.rc3179367032@nixpkgs.nixlore.dev>
In-Reply-To: <490587.rc3178667806@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.rc3178667806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3179367032
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -428,21 +429,63 @@ in
> [...]
> -                ];
> +              dashboards = mkOption {
> +                type = types.nullOr format.type;
>                  default =
> -                  if (cfg.lovelaceConfig != null || cfg.lovelaceConfigFile != null) then "yaml" else "storage";
> +                  if (cfg.lovelaceConfig != null || cfg.lovelaceConfigFile != null) then
> +                    {
> +                      lovelace = {

Done. Moved the default into `config.lovelace.dashboards.nixos-lovelace` with `mkDefault` so user defined dashboards merge instead of overriding.
