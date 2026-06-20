From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS: ArchiSteamFarm: Copy Bot Configs on Startup
Date: Sat, 20 Jun 2026 16:47:45 +0000
Message-ID: <493291.rc3447021294@nixpkgs.nixlore.dev>
In-Reply-To: <493291.patch.4d2f734a8538@nixpkgs.nixlore.dev>
References: <493291@nixpkgs.nixlore.dev> <493291.patch.4d2f734a8538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493291#discussion_r3447021294
X-GitHub-Login: SuperSandro2000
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

```suggestion
            [[ -f "''${f%.nixbot}" ]] && rm "''${f%.nixbot}"
```
