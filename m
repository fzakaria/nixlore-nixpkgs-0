From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] config.{allow,block}listedLicenses: fixups
Date: Fri, 31 Oct 2025 00:53:37 +0000
Message-ID: <457038.rc2479884795@nixpkgs.nixlore.dev>
In-Reply-To: <457038.patch.2386ea3532e0@nixpkgs.nixlore.dev>
References: <457038@nixpkgs.nixlore.dev> <457038.patch.2386ea3532e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457038#discussion_r2479884795
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -235,7 +235,10 @@ let
>          `allowUnfree` is enabled. It is not a generic allowlist for all types of licenses.
>        '';
>        default = [ ];
> -      type = types.listOf (types.attrsOf types.anything);
> +      # NOTE: The type should be `types.listOf (types.attrsOf types.anything)` -- however, this causes infinite
> +      # recursion when `config` is a function for reasons which aren't immediately clear.
> +      # For now, we use types.raw, the same type used by `freeformType`.

It seems clear to me: the available attributes of `pkgs` depend on at least `config.allowAliases`, so `pkgs.lib` cannot be resolved without considering at least some of `config`?
