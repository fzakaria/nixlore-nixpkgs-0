From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Fri, 06 Nov 2026 15:43:00 +0000
Message-ID: <574069.rc4494335432@nixpkgs.nixlore.dev>
In-Reply-To: <574069.rc4326742121@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.rc4326742121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4494335432
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
> @@ -0,0 +1,799 @@
> [...]
> +          handle {
> +            reverse_proxy ${cfg.settings.internal.app_proxy_endpoint}
> +          }
> +        '';
> +      };
> +    };
> +
> +    services.nginx = mkIf (cfg.enable && cfg.aux.nginx.enable) {

I have copied the bentopdf vhost option, but I don't think moving the locations to the subservices is a good idea. The reverse proxy does need to serve all these routes, and all the subservices besides livekit are required. They are only really individually toggleable because I didn't want to force people into a single-node setup when using the module.
