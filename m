From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add a gitConfig argument and a config option to set a default
Date: Wed, 24 Sep 2025 00:56:07 +0000
Message-ID: <443788.rc2373788169@nixpkgs.nixlore.dev>
In-Reply-To: <443788.patch.80d9975bd449@nixpkgs.nixlore.dev>
References: <443788@nixpkgs.nixlore.dev> <443788.patch.80d9975bd449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443788#discussion_r2373788169
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -105,6 +105,23 @@ let
>        '';
>      };
>  
> +    gitConfig = mkOption {
> +      type = types.attrsOf (types.attrsOf types.anything);

It's probably not possible to do so because of infinite recursion, but `pkgs.formats.gitIni {}` would in theory give an accurate `type` and matching `generate name value :: File`
