From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: ArchiSteamFarm: Copy Bot Configs on Startup
Date: Sat, 20 Jun 2026 22:43:52 +0000
Message-ID: <493291.rc3447609455@nixpkgs.nixlore.dev>
In-Reply-To: <493291.rc3447020804@nixpkgs.nixlore.dev>
References: <493291@nixpkgs.nixlore.dev> <493291.rc3447020804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493291#discussion_r3447609455
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/archisteamfarm.nix b/nixos/modules/services/games/archisteamfarm.nix
> @@ -248,48 +248,38 @@ in
> [...]
> +            ln -fs ${ipc-config} config/IPC.config
> +          ''}
>  
> -            ${lib.optionalString (cfg.bots != { }) ''
> -              ln -fs ${createBotsScript}/* config/
> -            ''}
> +          for f in config/*.nixbot; do
> +            [[ -f "$f" ]] || continue

This is meant as a more compatible alternative to enabling nullglob. By default, when there's no file that matches the wildcard, it will be treated as a literal, running the loop once with the literal value `f="config/*.nixbot"`. Adding this check here prevents an error from trying to delete a non-existent file when that happens.
