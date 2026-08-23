From: "flippette" <flippette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: add [ip] source
Date: Sun, 23 Aug 2026 19:25:09 +0000
Message-ID: <555644.rc3839383373@nixpkgs.nixlore.dev>
In-Reply-To: <555644.rc3839285329@nixpkgs.nixlore.dev>
References: <555644@nixpkgs.nixlore.dev> <555644.rc3839285329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555644#discussion_r3839383373
X-GitHub-Login: flippette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
> @@ -353,6 +362,13 @@ in
> [...]
>          };
> +        ip = {
> +          enable = cfg.enableIP;
> +        }
> +        // lib.optionalAttrs cfg.enableIP {
> +          method = "ichnaea";
> +          url = cfg.geoProviderUrl;
> +        };

i've added those, thank you for the review!
