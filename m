From: "oskardotglobal" <oskardotglobal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pelican-panel: init, nixos/tests/pelican-panel: init, nixos/pelican-wings: init, pelican-panel: init at 1.0.0-rc.2, pelican-wings: init at 1.0.0-rc.1
Date: Wed, 07 Oct 2026 08:36:24 +0000
Message-ID: <524420.rc4204786331@nixpkgs.nixlore.dev>
In-Reply-To: <524420.rc4174349721@nixpkgs.nixlore.dev>
References: <524420@nixpkgs.nixlore.dev> <524420.rc4174349721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524420#discussion_r4204786331
X-GitHub-Login: oskardotglobal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
> @@ -0,0 +1,347 @@
> [...]
> +    ln -sfn "$STATE/.env" "$WWW/.env"
> +
> +    chmod -R o+rX "$WWW/public"
> +    chown -R pelican:pelican "$STATE"
> +
> +    # Run migrations and cache optimizations as the pelican user
> +    cd "$WWW"
> +    ${pkgs.sudo}/bin/sudo -u pelican ${php}/bin/php artisan migrate --force

Sure, here it would make sense
