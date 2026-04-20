From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Mon, 20 Apr 2026 20:40:36 +0000
Message-ID: <509595.rc3113538273@nixpkgs.nixlore.dev>
In-Reply-To: <509595.rc3107648311@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.rc3107648311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3113538273
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -39,16 +41,118 @@ in
> [...]
> +    process.argv =
> +      let
> +        flagsMeta = options.process.flags.valueMeta.attrs;
> +      in
> +      lib.mkMerge (
> +        lib.mapAttrsToList (
> +          name: value:
> +          lib.mkOrder (flagsMeta.${name}.configuration.config.order) (

yes, look at PR  https://github.com/NixOS/nixpkgs/pull/510698 we have a newer type there. but it still uses mkOrder under the hood, I think mkOrder is the correct surface here to expose to the user, since it what the rest of the module system already uses.
