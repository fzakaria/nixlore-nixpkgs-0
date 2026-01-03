From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Sat, 03 Jan 2026 22:39:41 +0000
Message-ID: <454213.rc2659190253@nixpkgs.nixlore.dev>
In-Reply-To: <454213.patch.6661d2fcc798@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.patch.6661d2fcc798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2659190253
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

i think this should be more like: https://github.com/NixOS/nixpkgs/blob/070cc2146cf328356d93ba4b8e318750e241b835/nixos/modules/services/web-apps/homer.nix#L155-L179

this will allow other to perfectly customize the headers, different webservers, ...

firewall-config + port configuration should not be part in my opinion, because the whole service is a static site.
