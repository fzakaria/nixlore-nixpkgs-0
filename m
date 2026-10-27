From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Tue, 27 Oct 2026 23:06:51 +0000
Message-ID: <524420.rc4395174966@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4395174966
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,348 @@
> [...]
> +          admin off
> +        '';
> +
> +        virtualHosts.":${toString cfg.port}".extraConfig = ''
> +          root * /var/lib/pelican/www/public
> +          encode gzip
> +          file_server
> +          php_fastcgi 127.0.0.1:9000

```suggestion
          php_fastcgi unix//run/phpfpm/pelican.sock
```
saves a port on the machine
