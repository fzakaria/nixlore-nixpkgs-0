From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.extendMkDerivation: add argument excludeFunctionArgNames and improve argument documentation
Date: Thu, 06 Nov 2025 13:38:26 +0000
Message-ID: <459124.rc2498999581@nixpkgs.nixlore.dev>
In-Reply-To: <459124.patch.302670328015@nixpkgs.nixlore.dev>
References: <459124@nixpkgs.nixlore.dev> <459124.patch.302670328015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459124#discussion_r2498999581
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -763,11 +763,12 @@ rec {
> [...]
>  
>      `extendMkDerivation`-specific configurations
> -    : `constructDrv`: Base build helper, the `mkDerivation`-like build helper to extend.
> -    : `excludeDrvArgNames`: Argument names not to pass from the input fixed-point arguments to `constructDrv`. Note: It doesn't apply to the updating arguments returned by `extendDrvArgs`.
> -    : `extendDrvArgs` : An extension (overlay) of the argument set, like the one taken by [overrideAttrs](#sec-pkg-overrideAttrs) but applied before passing to `constructDrv`.
> -    : `inheritFunctionArgs`: Whether to inherit `__functionArgs` from the base build helper (default to `true`).
> -    : `transformDrv`: Function to apply to the result derivation (default to `lib.id`).
> +    : `constructDrv` (required): Base build helper, the `mkDerivation`-like build helper to extend.

A prior issue unrelated to this PR, but this [definition list](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#definition-lists) syntax is incorrect.

The `:` prefix indicates this line is the "definition" of the prior line, so it should look like:

```
`foo`
: definition for `foo`.

`bar`
: definition for `bar`.

`settings`
: `subopt`
  : definition for `settings.subopt`.

  `subopt2`
  : definition for `settings.subopt2`.
```

Normally I'd call this out-of-scope, but since you have a "adjust default value documentation" commit, you could also justify including a "fix definition list syntax" commit earlier in the patch series.
