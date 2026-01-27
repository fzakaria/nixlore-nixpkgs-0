From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 27 Jan 2026 11:39:04 +0000
Message-ID: <442904.rc2731592007@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2731592007
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,251 @@
> [...]
> +            "PORTMASTER_RUNTIME_DIR=/var/lib/portmaster/runtime"
> +          ];
> +        };
> +    };
> +
> +    networking.firewall.allowedTCPPorts = lib.optionals (cfg.openFirewall && cfg.settings.devmode) [
> +      817
> +    ];

If this is intended to only be used on the same machine, it's probably fine to just drop it entirely (along with the `openFirewall` option). You can access your own local ports without an open firewall rule.

If you want to be very kind you can make an option for setting the port, so that it can be `networking.firewall.allowedTCPPorts = [ config.services.portmaster.port ]` or something to that effect. Either with or without this config.
