From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 29 Oct 2026 13:23:19 +0000
Message-ID: <524420.rc4412838431@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4412838431
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,349 @@
> [...]
> +        '';
> +
> +        virtualHosts.":${toString cfg.port}".extraConfig = ''
> +          root * /var/lib/pelican/www/public
> +          encode gzip
> +          file_server
> +          php_fastcgi unix//run/phpfpm/pelican.sock
> +        '';

```suggestion
        virutalHosts = 
        let
          host = if cfg.enableTraefik then ":{toString cfg.port}" else "${cfg.domain}:${cfg.port}";
        in
        {
          "${host}".extraConfig = ''
            root * /var/lib/pelican/www/public
            encode gzip
            file_server
            php_fastcgi unix//run/phpfpm/pelican.sock
          ''
        };
```
So you could use caddy as default proxy.
