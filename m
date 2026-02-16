From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 16 Feb 2026 14:42:01 +0000
Message-ID: <488014.rc2812759138@nixpkgs.nixlore.dev>
In-Reply-To: <488014.rc2785009218@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.rc2785009218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2812759138
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -13,6 +13,17 @@ let
> [...]
> +  nixpkgsRoot = toString ../../.. + "/";
> +  stripNixpkgsRootFromKeys = lib.mapAttrs' (
> +    file: value: lib.nameValuePair (lib.removePrefix nixpkgsRoot file) value
> +  );
> +
> +  moduleMeta = (pkgs.nixos { }).config.meta;
> +
> +  # Currently just nixos module maintainers, but in the future we can use this for code owners too

Currently code owners use an entirely separate code path:
- https://github.com/NixOS/nixpkgs/blob/b3a755582af1bbdc7f4b49ab67484ca6d6ad6920/ci/eval/compare/default.nix#L235-L236
- https://github.com/NixOS/nixpkgs/blob/b3a755582af1bbdc7f4b49ab67484ca6d6ad6920/ci/github-script/bot.js#L457

When it can be using the same one. In particular code owners are another file-maintainer mapping just like module maintainers, which is why it would make sense to extend these `fileMaintainers`/`fileTeams` mappings to incorporate code owners too.
