From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Sun, 19 Apr 2026 23:03:06 +0000
Message-ID: <509595.rc3107648311@nixpkgs.nixlore.dev>
In-Reply-To: <509595.patch.ba2d090fc272@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.patch.ba2d090fc272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3107648311
X-GitHub-Login: midischwarz12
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

Is there a better way to do this than `mkOrder`? This kind of feels like a hack.
