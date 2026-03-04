From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: add nginx support
Date: Wed, 04 Mar 2026 01:43:40 +0000
Message-ID: <490234.rc2881361450@nixpkgs.nixlore.dev>
In-Reply-To: <490234.patch.0011ddd37d69@nixpkgs.nixlore.dev>
References: <490234@nixpkgs.nixlore.dev> <490234.patch.0011ddd37d69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490234#discussion_r2881361450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -135,5 +150,28 @@ in
> [...]
> +          locations."/" = {
> +            proxyPass = "http://${cfg.settings.listen-http or defaultListen}";
> +            proxyWebsockets = true;
> +            recommendedProxySettings = false;
> +            extraConfig = ''
> +              proxy_set_header Host $host;
> +              proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
> +

We are missing some headers from here https://github.com/NixOS/nixpkgs/blob/996f957fc6ecfe1658f1af972e7a69d4974c53ef/nixos/modules/services/web-servers/nginx/default.nix#L250-L260
