From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 09 Feb 2026 21:20:04 +0000
Message-ID: <488014.rc2784582203@nixpkgs.nixlore.dev>
In-Reply-To: <488014.rc2783416384@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.rc2783416384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2784582203
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/maintainers.nix b/ci/eval/compare/maintainers.nix
> @@ -13,6 +13,17 @@ let
> [...]
>    };
>  
> +  nixpkgsRoot = toString ../../.. + "/";
> +  stripNixpkgsRootFromKeys = lib.mapAttrs' (
> +    file: value: lib.nameValuePair (lib.removePrefix nixpkgsRoot file) value
> +  );
> +
> +  moduleMeta = (pkgs.nixos { }).config.meta;

Probably better for a separate PR, doesn't need to be part of this one
