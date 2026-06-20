From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: ArchiSteamFarm: Copy Bot Configs on Startup
Date: Sat, 20 Jun 2026 22:51:18 +0000
Message-ID: <493291.rc3447616372@nixpkgs.nixlore.dev>
In-Reply-To: <493291.rc3447021294@nixpkgs.nixlore.dev>
References: <493291@nixpkgs.nixlore.dev> <493291.rc3447021294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493291#discussion_r3447616372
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

I *can* do this, but I was trying to keep it consistent with the above code. I want to use the continue for the first check so that it skips this check as well (which could maybe cause problems in that case). Seems like the options are to a) have the two checks differ (first using `|| continue` and the second using `&& rm`), b) switch both to use `&& rm`, and duplicate the first check in the second rm (so `[[ -f "$f" ]] && [[ -f "${f%nixbot}" ]] && rm "${f%nixbot}"`), or c) keep it as is. I'd say it's up to you which option is preferred (though it will also depend on the other review comment).
