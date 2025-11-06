From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.extendMkDerivation: add argument excludeFunctionArgNames and improve argument documentation
Date: Thu, 06 Nov 2025 14:40:22 +0000
Message-ID: <459124.rc2499212316@nixpkgs.nixlore.dev>
In-Reply-To: <459124.patch.302670328015@nixpkgs.nixlore.dev>
References: <459124@nixpkgs.nixlore.dev> <459124.patch.302670328015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459124#discussion_r2499212316
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -850,10 +853,12 @@ rec {
> [...]
> -        # Recover the __functionArgs from the derived build helper
> -        // functionArgs (extendDrvArgs { })
> +        removeAttrs (
> +          # Inherit the __functionArgs from the base build helper
> +          optionalAttrs inheritFunctionArgs (removeAttrs (functionArgs constructDrv) excludeDrvArgNames)
> +          # Recover the __functionArgs from the derived build helper
> +          // functionArgs (extendDrvArgs { })
> +        ) excludeFunctionArgNames

The semantics here, as I understand them:

1. If `inheritFunctionArgs` is set to `true` (the default)
   a. Whatever the arguments are to `constructDrv` will be used
   b. Except for those listed in `excludeDrvArgNames`, which will be excluded.
2. The arguments for the derived build helper will override that.
   So if `constructDrv` had an argument without a default, but the derived build helper had a default, the result would have a default.
3. Finally, no matter where it came from, if an argument is mentioned in the `excludeFunctionArgNames` list, it will be removed from the function arguments list.

I like those semantics.
