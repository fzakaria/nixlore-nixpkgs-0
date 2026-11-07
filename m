From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sat, 07 Nov 2026 15:37:41 +0000
Message-ID: <552946.rc4502519209@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4502519209
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,322 @@
> [...]
> +          name = cfg.settings.database.user;
> +          ensureDBOwnership = true;
> +          ensureClauses.createdb = true;
> +        }
> +      ];
> +    };
> +
> +    systemd.services.jellystat-postgresql-password = lib.mkIf cfg.settings.database.enable {

I wonder if we should use the postgresql socket and configure postgres to auth based on the user (in the default case). This would mean we wouldn't need a password file at all nor this unit, instead the system would allow the `jellystat` user to access the `jellystat` database. More [homebox](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/homebox.nix#L142-L160) references that may be helpful.
