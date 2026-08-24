From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Mon, 24 Aug 2026 10:53:44 +0000
Message-ID: <554366.rc3842780480@nixpkgs.nixlore.dev>
In-Reply-To: <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev> <554366.patch.775afc1dbc04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#discussion_r3842780480
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-pages/service.nix b/pkgs/by-name/gi/git-pages/service.nix
> @@ -0,0 +1,125 @@
> [...]
> +      pages = lib.mkOptionDefault "tcp/0.0.0.0:${toString cfg.port}";
> +      caddy = lib.mkOptionDefault (
> +        if cfg.caddyPort == null then "-" else "tcp/0.0.0.0:${toString cfg.caddyPort}"
> +      );
> +      metrics = lib.mkOptionDefault (
> +        if cfg.metricsPort == null then "-" else "tcp/0.0.0.0:${toString cfg.metricsPort}"
> +      );
> +    };

I don't really think this is nessecary, this could be an example value to me. I know I've done this in my own repo (in a seperate module that is, on purpose), but you're sort-of breaching the idea behind the RFC42 `settings` option [^1].

> Since with this approach there will be no more hardcoded defaults and composability is not a problem anymore, there is not a big need to have NixOS options for every setting anymore. Traditionally this has lead to huge modules with dozens of options, each of them only for a single field in the configuration. Such modules are problematic because they're hard to write, review and maintain, are generally of lower quality, fill the option listing with noise and more.

[^1]: https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
