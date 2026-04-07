From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yamtrack: init at 0.26.3; nixos/yamtrack: init module; package dependencies
Date: Tue, 07 Apr 2026 22:33:19 +0000
Message-ID: <501051.rc3048220965@nixpkgs.nixlore.dev>
In-Reply-To: <501051.rc3037091771@nixpkgs.nixlore.dev>
References: <501051@nixpkgs.nixlore.dev> <501051.rc3037091771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501051#discussion_r3048220965
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/yamtrack.nix b/nixos/modules/services/web-apps/yamtrack.nix
> @@ -0,0 +1,133 @@
> [...]
> +      };
> +    };
> +
> +    services.nginx = mkIf (cfg.virtualHost != null) {
> +      enable = true;
> +      # https://github.com/FuzzyGrim/Yamtrack/blob/v0.25.0/nginx.conf
> +      virtualHosts.${cfg.virtualHost} = {
> +        serverName = lib.mkDefault "yamtrack.localhost";

The idea here was that you get a working configuration out of the box if you just set `services.yamtrack.enable = true`. In this case the virtualHost would be yamtrack, and setting the serverName to "yamtrack" wouldn't make much sense. This way you can access yamtrack.localhost even if you have other virtualHosts configured for other services.
Maybe it would be enough to only apply this default if `cfg.virtualHost == "yamtrack"`?
