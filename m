From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: Fix support for SQLite (#266761)
Date: Fri, 13 Feb 2026 12:45:13 +0000
Message-ID: <480468.rc2804044093@nixpkgs.nixlore.dev>
In-Reply-To: <480468.patch.e034c48ed000@nixpkgs.nixlore.dev>
References: <480468@nixpkgs.nixlore.dev> <480468.patch.e034c48ed000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480468#discussion_r2804044093
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
> @@ -408,14 +421,14 @@ in
>          host = mkOption {
>            type = types.str;
>            default = "localhost";
> -          description = "Database host address.";
> +          description = "Database host address. Used only if database type is not SQLite.";

Said this already, but I think it'd also make sense to add warnings if any of these options are defined with `type == "sqlite"` (or if `path` is defined when `type != "sqlite"`)
