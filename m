From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: expose json schema over `passthru.jsonschema`
Date: Wed, 05 Aug 2026 09:11:00 +0000
Message-ID: <549232.rc3719355382@nixpkgs.nixlore.dev>
In-Reply-To: <549232.rc3718058985@nixpkgs.nixlore.dev>
References: <549232@nixpkgs.nixlore.dev> <549232.rc3718058985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549232#discussion_r3719355382
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/biome/package.nix b/pkgs/by-name/bi/biome/package.nix
> @@ -72,7 +72,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      unset BIOME_VERSION
>    '';
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    jsonschema = "${finalAttrs.finalPackage}/share/schema.json";

I don't think `"share"` is a common output name, and typically the FHS-style subpath is preserved even in the multi-output case.
I'm not exactly sure where this file would end up if the derivation were multi-output, so let's keep it simple.
