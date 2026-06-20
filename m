From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: ArchiSteamFarm: Copy Bot Configs on Startup
Date: Sat, 20 Jun 2026 23:30:14 +0000
Message-ID: <493291.rc3447651930@nixpkgs.nixlore.dev>
In-Reply-To: <493291.rc3447021294@nixpkgs.nixlore.dev>
References: <493291@nixpkgs.nixlore.dev> <493291.rc3447021294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493291#discussion_r3447651930
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
> @@ -248,48 +248,38 @@ in
> [...]
> -            ${lib.optionalString (cfg.bots != { }) ''
> -              ln -fs ${createBotsScript}/* config/
> -            ''}
> +          for f in config/*.nixbot; do
> +            [[ -f "$f" ]] || continue
> +            rm "$f"
> +            [[ -f "''${f%.nixbot}" ]] || continue
> +            rm "''${f%.nixbot}"

Actually, this would probably be a bad idea, even with that. If we use `&&`, then the `set -e` will abort the script if the file doesn't exist. The purpose of the check here is so that it will gracefully handle the case when the bot config is missing, but the flag file is present.
