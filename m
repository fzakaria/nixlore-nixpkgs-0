From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Sun, 18 Jan 2026 16:07:38 +0000
Message-ID: <480468.rc2702532556@nixpkgs.nixlore.dev>
In-Reply-To: <480468.patch.e034c48ed000@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev> <480468.patch.e034c48ed000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#discussion_r2702532556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -123,126 +123,140 @@ let
> [...]
> +              $wgDBname = "${cfg.database.name}";
> +            ''
> +          else
> +            ''
> +              $wgDBtype = "${cfg.database.type}";
> +              $wgDBserver = "${dbAddr}";
> +              $wgDBport = "${toString cfg.database.port}";
> +              $wgDBname = "${cfg.database.name}";

```suggestion
              $wgDBserver = "${dbAddr}";
              $wgDBport = "${toString cfg.database.port}";
```
