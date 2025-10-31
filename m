From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] config.{allow,block}listedLicenses: fixups
Date: Fri, 31 Oct 2025 03:22:13 +0000
Message-ID: <457038.rc2480061014@nixpkgs.nixlore.dev>
In-Reply-To: <457038.rc2479884795@nixpkgs.nixlore.dev>
References: <457038@nixpkgs.nixlore.dev> <457038.rc2479884795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457038#discussion_r2480061014
X-GitHub-Login: ConnorBaker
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

That would make sense for why `config.allowAliases` cannot depend on `pkgs`, but that doesn't make sense for licenses (the value of which should not add or remove packages, but determine whether they evaluate).
