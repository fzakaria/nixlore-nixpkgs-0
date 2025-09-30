From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] config, fetchNpmDeps: add npmRegistryOverrides
Date: Tue, 30 Sep 2025 14:38:29 +0000
Message-ID: <447451.rc2391827404@nixpkgs.nixlore.dev>
In-Reply-To: <447451.patch.712a4af338eb@nixpkgs.nixlore.dev>
References: <447451@nixpkgs.nixlore.dev> <447451.patch.712a4af338eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447451#discussion_r2391827404
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -139,6 +139,34 @@ let
> [...]
> +      type = types.nullOr types.str;
> +      description = ''
> +        A string containing a string with a JSON representation of NPM registry overrides for `fetchNpmDeps`.
> +
> +        This overrides the [`npmRegistryOverrides`](#opt-npmRegistryOverrides) option, see its documentation for more details.
> +      '';
> +      default =
> +        if config.npmRegistryOverrides != { } then builtins.toJSON config.npmRegistryOverrides else null;

Probably no need to have a separate `null` here, because there's not much cost to just using `{}` as the default throughout.
