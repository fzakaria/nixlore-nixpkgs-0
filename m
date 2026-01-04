From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Sun, 04 Jan 2026 17:09:35 +0000
Message-ID: <454213.rc2659801420@nixpkgs.nixlore.dev>
In-Reply-To: <454213.rc2659190253@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.rc2659190253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2659801420
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +      locations."~* \.(js|css|png|jpg|jpeg|gif|ico|svg|woff|woff2|ttf|eot)$".extraConfig = ''
> +        expires 1y;
> +        add_header Cache-Control "public, immutable";
> +      '';
> +    };
> +
> +    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;

yeah, just take a step back. imagine you have a config with:

```
services.bentopdf.enable = true;
services.nginx.defaultHTTPListenPort = 8080;
```

we would "define" the port twice, we would have to add:
```
services.bentopdf.port = config.services.nginx.defaultHTTPListenPort;
```

this seems to me just duplicate, and now we ignore the default values of the nginx options...

so imagine every service does this: we would constantly have conflicting values and redefine the port over and over again.

with the current setup we are overwriting the nginx default, which should not be done.
