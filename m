From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.extendMkDerivation: add argument excludeFunctionArgNames and improve argument documentation
Date: Thu, 06 Nov 2025 13:33:50 +0000
Message-ID: <459124.rc2498985720@nixpkgs.nixlore.dev>
In-Reply-To: <459124.patch.302670328015@nixpkgs.nixlore.dev>
References: <459124@nixpkgs.nixlore.dev> <459124.patch.302670328015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459124#discussion_r2498985720
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -763,11 +763,12 @@ rec {
> [...]
>      `extendMkDerivation`-specific configurations
> -    : `constructDrv`: Base build helper, the `mkDerivation`-like build helper to extend.
> -    : `excludeDrvArgNames`: Argument names not to pass from the input fixed-point arguments to `constructDrv`. Note: It doesn't apply to the updating arguments returned by `extendDrvArgs`.
> -    : `extendDrvArgs` : An extension (overlay) of the argument set, like the one taken by [overrideAttrs](#sec-pkg-overrideAttrs) but applied before passing to `constructDrv`.
> -    : `inheritFunctionArgs`: Whether to inherit `__functionArgs` from the base build helper (default to `true`).
> -    : `transformDrv`: Function to apply to the result derivation (default to `lib.id`).
> +    : `constructDrv` (required): Base build helper, the `mkDerivation`-like build helper to extend.
> +    : `excludeDrvArgNames` (default to `[ ]`): Argument names not to pass from the input fixed-point arguments to `constructDrv`. Note: It doesn't apply to the updating arguments returned by `extendDrvArgs`.

The [one sentence per line](https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line) guidance also applies to nix doc-comments IIUC.

If this was newly added by this PR, I would suggest:

```suggestion
    : `excludeDrvArgNames` (default to `[ ]`): Argument names not to pass from the input fixed-point arguments to `constructDrv`.
      Note: It doesn't apply to the updating arguments returned by `extendDrvArgs`.
```

Normally I'd call this out-of-scope, but since you have a "adjust default value documentation" commit, you could also justify including a "use one sentence per line" commit earlier in the patch series.
