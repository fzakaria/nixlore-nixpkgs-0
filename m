From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:21:22 +0000
Message-ID: <574069.rc4326742121@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326742121
X-GitHub-Login: charludo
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

nginx seems to fail even *with* livekit (see comment below about that), because this sets `forceSSL` but no `enableACME` or certs. I'd hide SSL behind an option at least.

To make it easier, you could also e.g. do the `vhost-options.nix` approach from bentopdf. Maybe also move the individual locations into each individual service's config blocks, so they only exist when relevant/that service is enabled?

IDK, this is currently a long, hard to adjust nginx config.
