From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Tue, 16 Sep 2025 15:19:43 +0000
Message-ID: <442904.rc2352863321@nixpkgs.nixlore.dev>
In-Reply-To: <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev> <442904.patch.1191021a7a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#discussion_r2352863321
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
> @@ -0,0 +1,194 @@
> [...]
> +        if [ ! -e "/usr/lib/portmaster/portmaster-core" ]; then
> +          echo "Creating portmaster symlinks manually..."
> +          mkdir -p /usr/lib/portmaster
> +          ln -sf ${cfg.package}/usr/lib/portmaster/portmaster-core /usr/lib/portmaster/portmaster-core
> +          ln -sf ${cfg.package}/usr/lib/portmaster/portmaster /usr/lib/portmaster/portmaster
> +          ln -sf ${cfg.package}/usr/lib/portmaster/portmaster.zip /usr/lib/portmaster/portmaster.zip
> +          ln -sf ${cfg.package}/usr/lib/portmaster/assets.zip /usr/lib/portmaster/assets.zip
> +        fi

This duplicates the tmpfiles settings above. Also tmpfiles.d is preferred over manually creating symlinks
