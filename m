From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.mkPackageVariants: init; openssl: migrate to mkPackageVariants
Date: Wed, 04 Mar 2026 17:29:52 +0000
Message-ID: <496617.rc2885117532@nixpkgs.nixlore.dev>
In-Reply-To: <496617.patch.48d87fd901cc@nixpkgs.nixlore.dev>
References: <496617@nixpkgs.nixlore.dev> <496617.patch.48d87fd901cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496617#discussion_r2885117532
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -1047,4 +1047,225 @@ rec {
> [...]
> +    }
> +
> +    # Result: default derivation (v2) with passthru.v1, passthru.v2
> +    # pkg.override { ... } flows through to the generic builder
> +    ```
> +    :::
> +  */
> +  mkPackageVariants =

Would it make sense to call it `mkPackageVersionSet` or something like that? My concern is "variant" here would get confused with `allowVariants` which controls the variant nixpkgs instances (things like pkgsLLVM, pkgsCross, etc).
