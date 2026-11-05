From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Thu, 05 Nov 2026 04:05:30 +0000
Message-ID: <524420.rc4476480791@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4452596954@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4452596954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4476480791
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,339 @@
> [...]
> +    exec ${pkgs.sudo}/bin/sudo -u pelican ${php}/bin/php artisan "$@"
> +  '';
> +
> +  autoConfig = {
> +    APP_DEBUG = false;
> +    APP_ENV = "production";
> +    APP_INSTALLED = true;
> +    APP_URL = cfg.domain;

You can already use pelican panel with a non-standard port by setting `domain` to `null` (it's default)

`APP_URL = "${cfg.domain}:${cfg.port};` wouldn't work anyways, if you had the panel behind a reverse proxy, (the most common use-case IMO) caddy would be serving the panel at port 8081 by default, and you'd want to set `cfg.domain` to say `https://panel.example.com`. Then, if the user tried to connect to `panel.example.com`, Pelican would attempt to redirect them to `APP_URL` which is `https://panel.example.com:8081`, which is not publicly accessible. Setting `cfg.port` to 80 or 443 would also conflict with the reverse proxy.

If `APP_URL` is empty, pelican doesn't try to redirect the user at all, so you can access the panel directly on port 8081.

You can also manually set `APP_URL` to whatever you want with `cfg.environment`, as it overrides the config we have here. 

Maybe this should be documented more explicitly? But it is the module's default, and implied by the documentation at least.
