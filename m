From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/services/service: add flags, flagFormat
Date: Mon, 20 Apr 2026 20:50:43 +0000
Message-ID: <509595.rc3113592912@nixpkgs.nixlore.dev>
In-Reply-To: <509595.rc3107648311@nixpkgs.nixlore.dev>
References: <509595@nixpkgs.nixlore.dev> <509595.rc3107648311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509595#discussion_r3113592912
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

Yeah, that looks like a much nicer utility for this. 

I don't think we need to necessarily wait for #510698 to merge. But I guess we should leave a comment to change the impl after it merges.
