From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Wed, 12 Aug 2026 17:26:00 +0000
Message-ID: <545183.rc3768734715@nixpkgs.nixlore.dev>
In-Reply-To: <545183.patch.28bcf71a2c92@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.patch.28bcf71a2c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3768734715
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pumpkin.nix b/nixos/modules/services/games/pumpkin.nix
> @@ -0,0 +1,908 @@
> [...]
> +          { print }
> +        ' "$STATE_DIRECTORY/pumpkin.toml"
> +      ''
> +      + lib.optionalString (cfg.whitelist.entries != [ ]) ''
> +        if [ ! -e "$STATE_DIRECTORY/whitelist.json" ]; then
> +          install -m600 ${whitelistFile} "$STATE_DIRECTORY/whitelist.json"
> +        fi
> +      '';

I'd still like it if we could bring in that patch early, then we can drop the preStart and point pumpkin to `@/the/password/file`

https://github.com/Pumpkin-MC/Pumpkin/pull/2554
