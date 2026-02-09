From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ci: module maintainer review requests; nixos/modules: init `meta.teams`
Date: Mon, 09 Feb 2026 21:25:58 +0000
Message-ID: <488014.rc2784602531@nixpkgs.nixlore.dev>
In-Reply-To: <488014.rc2783424068@nixpkgs.nixlore.dev>
References: <488014@nixpkgs.nixlore.dev> <488014.rc2783424068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488014#discussion_r2784602531
X-GitHub-Login: infinisil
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

There's [here](https://github.com/NixOS/nixpkgs/blob/30260298742c11594fad7493b8f8f85d9d585003/nixos/doc/manual/default.nix#L35-L82), but I don't think it's worth pulling that out
