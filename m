From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 09 Feb 2026 23:18:34 +0000
Message-ID: <488014.rc2785008272@nixpkgs.nixlore.dev>
In-Reply-To: <488014.rc2783424068@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.rc2783424068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2785008272
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -13,6 +13,17 @@ let
>      config.allowAliases = false;
>    };
>  
> +  nixpkgsRoot = toString ../../.. + "/";
> +  stripNixpkgsRootFromKeys = lib.mapAttrs' (
> +    file: value: lib.nameValuePair (lib.removePrefix nixpkgsRoot file) value

It's also a few other places (I know it's in the docs build also)
