From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] config, fetchNpmDeps: add npmRegistryOverrides
Date: Sun, 12 Oct 2025 03:52:07 +0000
Message-ID: <447451.rc2423320077@nixpkgs.nixlore.dev>
In-Reply-To: <447451.patch.712a4af338eb@nixpkgs.nixlore.dev>
References: <447451@nixpkgs.nixlore.dev> <447451.patch.712a4af338eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447451#discussion_r2423320077
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -139,6 +139,33 @@ let
> [...]
> +      default = { };
> +      example = {
> +        "registry.npmjs.org" = "my-mirror.local/registry.npmjs.org";
> +      };
> +    };
> +
> +    npmRegistryOverridesString = mkOption {
> +      type = types.nullOr types.str;

This value can/should never be `null` because it is derived from `config.npmRegistryOverrides` which must be an attribute set of strings. It should always be a non-empty string (the least is can be is `"{}"`). Depending on how little you trust people you could check that the string begins and ends with curly braces or even go so far as to check whether the string, when converted from JSON, is an attribute set of strings.
