From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Sun, 04 Jan 2026 08:09:27 +0000
Message-ID: <454213.rc2659489653@nixpkgs.nixlore.dev>
In-Reply-To: <454213.rc2659190253@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.rc2659190253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2659489653
X-GitHub-Login: charludo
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

bentopdf has docs about using it behind nginx: https://github.com/alam00000/bentopdf/blob/d9561d79b9eef5b0853dc8bfb3ef7cc9323a47c7/docs/self-hosting/nginx.md so I followed the recommendations there, at least as closely as it made sense. Added a comment about where the config is from.

> firewall-config + port configuration should not be part in my opinion, because the whole service is a static site.

This is what I've also been in disagreement about with the previous reviewer. If we just plain do not want to provide an nginx config for the static page at all, then it makes no sense to have this module at all. We can then just merge the package, containing the built static site.

However, that means that anyone on NixOS who wants to host bentopdf needs to essentially re-do all the work from this PR's module, and that feels fundamentally incongruous with the nix approach. As a user, I *want* to just be able to do

```nix
services.bentopdf.enable = true;
```

and have the site up and running on some default port, like with any other service. Most webservices in nixpkgs come with their own server (axum, wsgi, nodejs,...), because they need backend functionality. The nginx config from this PR is just a very minimal analogue of that, serving the (static) page on a port, just like a "normal" webservice would. IMO the benefits outweigh the unusual-ness here.
