From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Sun, 01 Nov 2026 13:53:59 +0000
Message-ID: <524420.rc4435921887@nixpkgs.nixlore.dev>
In-Reply-To: <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.patch.4808a47370c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4435921887
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,356 @@
> [...]
> +          "listen.owner" = mkDefault config.services.caddy.user;
> +          "listen.group" = mkDefault config.services.caddy.group;
> +          "pm" = "dynamic";
> +          "pm.max_children" = 10;
> +          "pm.start_servers" = 2;
> +          "pm.min_spare_servers" = 2;
> +          "pm.max_spare_servers" = 5;
> +          "chdir" = "/var/lib/pelican/www";

```suggestion
          "chdir" = "${cfg.dataDir}/www";
```
