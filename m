From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Wed, 08 Oct 2025 09:27:05 +0000
Message-ID: <425872.rc2413205447@nixpkgs.nixlore.dev>
In-Reply-To: <425872.rc2408924819@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.rc2408924819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2413205447
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,330 @@
> [...]
> +      enable = true;
> +      virtualHosts.${cfg.nginx.virtualHost} = {
> +        listen = [
> +          {
> +            addr = cfg.host;
> +            port = cfg.port;
> +          }
> +        ];

I'm a bit torn on this. My first reaction was "why does the service want to setup Nginx, normally I would do it myself". After digging in a bit more deeper I think that in the case of BookLore there is some value in the module setting up the reverse proxy for two reasons:
- BookLore expects a reverse proxy to serve the web UI and we can `proxyPass` to the backend only for `/api/` and `/ws`. For other services a single `proxyPass` is enough.
- there is a bunch of extra configuration needed to get everything to work. Maintaining it once in the module seems like a win to me.

I found that there is prior art in other modules providing Nginx configuration and allowing users to tweak `listen`. [Have a look here](https://mynixos.com/search?q=nginx.listen).

Maybe we can follow the same approach where they are basically re-using Nginx configuration instead of wrapping it. This is how [options are defined](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/davis.nix#L222:L243) and this is how [the module configuration is merged into Nginx configuration](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/davis.nix#L486:L531).

I believe this is a promising approach as we are going to set the stuff we need in the module for all the users and we are also going to follow a pattern that seems to work well for other services.
