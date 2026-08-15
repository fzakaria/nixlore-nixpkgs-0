From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sat, 15 Aug 2026 06:43:57 +0000
Message-ID: <524420.rc3788758525@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.7b660327a8df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r3788758525
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
> @@ -0,0 +1,125 @@
> [...]
> +          passHostHeader = true;
> +          servers = [ { url = "http://127.0.0.1:${toString cfg.apiPort}"; } ];
> +        };
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ 2022 ] ++ optional (!cfg.enableTraefik) cfg.apiPort;

nit(?): I guess you could just not enable `openFirewall` to do this, but I think it would be better to not automatically open the apiPort option if Traefik is disabled, so that if anybody is using a different reverse proxy for the wings (like me), it won't just have the port automatically open to whatever the machine is connected to. Seems like it would be unexpected behavior to me...? Unsure.

Maybe there could be more expanding of the options, such as having an api and SFTP sections defined with the nix options and then each of those sections could have their own `openFirewall` options.

Alternatively, maybe this behavior could be noted in the description for openFirewall.
