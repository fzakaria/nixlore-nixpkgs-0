From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/customisation: add overrideVariant to preserve API in by-name migrations, fix formatting in docstring
Date: Thu, 02 Jul 2026 03:03:33 +0000
Message-ID: <537454.rc3510195034@nixpkgs.nixlore.dev>
In-Reply-To: <537454.patch.ef4291232e57@nixpkgs.nixlore.dev>
References: <537454@nixpkgs.nixlore.dev> <537454.patch.ef4291232e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537454#discussion_r3510195034
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -215,6 +215,42 @@ rec {
> [...]
> +
> +      ```
> +      overrideVariant :: Derivation -> [String] -> AttrSet -> AttrSet -> Derivation
> +      ```
> +  */
> +  overrideVariant =
> +    basePackage: excludeArgs: variantOverrides: variantArgs:
> +    basePackage.override (variantOverrides // removeAttrs variantArgs (excludeArgs ++ [ "lib" ]));

I wonder if automatically adding `basePackage` to the exclusion list could be a good idea. I imagine in a lot of cases that would be the only thing being explicitly removed. (It may make calls of the function less understandable, though.. is there a way to not require the empty list?) Maybe that could break packages which use themselves in tests though... but I think `finalAttrs.finalPackage` is the idiomatic way to do that now.
