From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellystat: init module
Date: Sat, 07 Nov 2026 15:35:31 +0000
Message-ID: <552946.rc4502511381@nixpkgs.nixlore.dev>
In-Reply-To: <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
References: <552946@nixpkgs.nixlore.dev> <552946.patch.03d7c60b5a14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552946#discussion_r4502511381
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellystat.nix b/nixos/modules/services/misc/jellystat.nix
> @@ -0,0 +1,322 @@
> [...]
> +        assertion = cfg.settings.database.enable -> cfg.settings.database.passwordFile != null;
> +        message = ''
> +          services.jellystat requires POSTGRES_PASSWORD when making a database. Please set database.passwordFile.
> +        '';
> +      }
> +    ];
> +
> +    users.groups.${cfg.group} = { };

This may conflict for users that are re-using a group or the group already exists. I recommend gating this on if the user has left it as default.

something like [homebox](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/homebox.nix#L114-L123) uses. (just continuing homebox as it's top of mind there are other examples in nixpkgs!).
