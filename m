From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchgit: add a gitConfig argument and a config option to set a default
Date: Thu, 25 Sep 2025 08:53:49 +0000
Message-ID: <443788.rc2378316776@nixpkgs.nixlore.dev>
In-Reply-To: <443788.rc2373788169@nixpkgs.nixlore.dev>
References: <443788@nixpkgs.nixlore.dev> <443788.rc2373788169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443788#discussion_r2378316776
X-GitHub-Login: balsoft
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

Even if it's possible to avoid infinite recursion, I would prefer to avoid making `config` depend on `system` (which is pretty much required to pull in `pkgs`).
