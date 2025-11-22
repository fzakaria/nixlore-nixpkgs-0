From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud-spreed-signaling: init module
Date: Sat, 22 Nov 2025 12:47:52 +0000
Message-ID: <458884.rc2553122631@nixpkgs.nixlore.dev>
In-Reply-To: <458884.rc2553110173@nixpkgs.nixlore.dev>
References: <458884@nixpkgs.nixlore.dev> <458884.rc2553110173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458884#discussion_r2553122631
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextcloud-spreed-signaling.md b/nixos/modules/services/networking/nextcloud-spreed-signaling.md
> @@ -0,0 +1,69 @@
> [...]
> +        proxyPass = "http://127.0.0.1:8080/spreed";
> +        extraConfig = ''
> +          proxy_set_header Upgrade $http_upgrade;
> +          proxy_set_header Connection "Upgrade";
> +        '';
> +      };
> +    };
> +  };

That's what `config.services.nginx.recommendedProxySettings = true;` does, see:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-servers/nginx/default.nix#L250-L260

and

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-servers/nginx/default.nix#L105-L112
