From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pumpkin: init at 0-unstable-2026-07-25; nixos/pumpkin: init module
Date: Tue, 11 Aug 2026 11:04:27 +0000
Message-ID: <545183.rc3757368711@nixpkgs.nixlore.dev>
In-Reply-To: <545183.r4905529319@nixpkgs.nixlore.dev>
References: <545183@nixpkgs.nixlore.dev> <545183.r4905529319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545183#discussion_r3757368711
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pumpkin-mc.nix b/nixos/modules/services/games/pumpkin-mc.nix
> @@ -0,0 +1,1046 @@
> [...]
> +    advancement = {
> +      save_advancements = cfg.advancement.saveAdvancements;
> +    };
> +  }
> +  // lib.optionalAttrs (cfg.basic.faviconPath != null) { favicon_path = cfg.basic.faviconPath; }
> +  // lib.optionalAttrs (cfg.seed != null) { inherit (cfg) seed; };
> +
> +  finalSettings = lib.recursiveUpdate cfg.settings structuredSettings;

You're close but not quite following RFC-42

https://github.com/NixOS/rfcs/blob/45b76f20add8d7e0e1d0bc0eed9357b067c899a6/rfcs/0042-config-option.md

The structured settings should be defined under `.settings` not separate. It'll also mean you don't need to re-create the structure again to account for `playerData` -> `player_data`
