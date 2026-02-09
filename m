From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 09 Feb 2026 23:18:53 +0000
Message-ID: <488014.rc2785009218@nixpkgs.nixlore.dev>
In-Reply-To: <488014.patch.7fe44998ab73@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.patch.7fe44998ab73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2785009218
X-GitHub-Login: philiptaron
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

What do you mean by this?
