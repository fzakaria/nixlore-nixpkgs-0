From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Sun, 18 Jan 2026 16:07:16 +0000
Message-ID: <480468.rc2702532219@nixpkgs.nixlore.dev>
In-Reply-To: <480468.patch.e034c48ed000@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev> <480468.patch.e034c48ed000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#discussion_r2702532219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -123,126 +123,140 @@ let
> [...]
> +          $wgEnotifWatchlist = false; # UPO
> +          $wgEmailAuthentication = true;
> 
> -        ${optionalString (cfg.database.type == "mysql") ''
> -          # MySQL table options to use during installation or update
> -          $wgDBTableOptions = "ENGINE=InnoDB, DEFAULT CHARSET=binary";
> -        ''}
> +          ## Database settings

```suggestion
          ## Database settings
        $wgDBtype = "${cfg.database.type}";
        $wgDBname = "${cfg.database.name}";
```
