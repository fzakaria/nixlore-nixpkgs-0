From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: migrate lovelace config to dashboards format
Date: Mon, 04 May 2026 06:24:14 +0000
Message-ID: <490587.rc3179701771@nixpkgs.nixlore.dev>
In-Reply-To: <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
References: <490587@nixpkgs.nixlore.dev> <490587.patch.8bd5215cad55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490587#discussion_r3179701771
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -428,21 +430,29 @@ in
> [...]
> +                description = ''
> +                  Lovelace dashboard definitions. When {option}`lovelaceConfig` or
> +                  {option}`lovelaceConfigFile` is set, a YAML-mode dashboard named
> +                  `nixos-lovelace` is added by default.
> +
> +                  See <https://www.home-assistant.io/lovelace/dashboards/> for details.
> +                '';
> +              };

```suggestion
              dashboards.nixos-lovelace = mkOption {
                type = types.nullOr format.type;
                default = if cfg.lovelaceConfig != null || cfg.lovelaceConfigFile != null then {
                  mode = "yaml";
                  filename = "ui-lovelace.yaml";
                  title = "Overview";
                  icon = "mdi:view-dashboard";
                  show_in_sidebar = true;
                } else null;
              };
```
