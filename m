From: "amz-x" <amz-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: add [ip] source
Date: Sun, 23 Aug 2026 18:40:08 +0000
Message-ID: <555644.rc3839285329@nixpkgs.nixlore.dev>
In-Reply-To: <555644.patch.4db1fc8099cb@nixpkgs.nixlore.dev>
References: <555644@nixpkgs.nixlore.dev> <555644.patch.4db1fc8099cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555644#discussion_r3839285329
X-GitHub-Login: amz-x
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

Looks good, just a few suggestions.

According to the [man pages](https://man.archlinux.org/man/geoclue.5.txt) there are additional **method** options available and an **accuracy** property that can be included. 

The **method** can be an optional configuration property, for example: `ichnaea` (default), `gmaps` and `reallyfreegeoip`.

The **accuracy** property can also be optional defaulting to `30000.0`.

Would be great if these can be included in the PR.
