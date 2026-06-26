From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Fri, 26 Jun 2026 14:28:33 +0000
Message-ID: <532071.rc3482029500@nixpkgs.nixlore.dev>
In-Reply-To: <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3482029500
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -121,18 +150,61 @@ in
> [...]
> +          };
> +        };
>      systemd.services.homebox = {
> -      requires = lib.optional cfg.database.createLocally "postgresql.target";
> -      after = lib.optional cfg.database.createLocally "postgresql.target";
> -      environment = lib.filterAttrs (_: v: v != null) cfg.settings;
> +      requires =
> +        lib.optionals (cfg.settings.HBOX_AUTH_API_KEY_PEPPER_FILE == "/etc/homebox/api-pepper-secret") [

Also I feel like it is suboptimal to make this dependent on HBOX_AUTH_API_KEY_PEPPER_FILE being a specific value. Maybe make it dependent on `! (cfg.settings ? HBOX_AUTH_API_KEY_PEPPER_FILE || cfg.settings ? HBOX_AUTH_API_KEY_PEPPER)` ?
