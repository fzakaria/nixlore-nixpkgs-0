From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] buildEnv: support fixed-point arguments
Date: Tue, 07 Oct 2025 13:03:49 +0000
Message-ID: <432957.rc2410565636@nixpkgs.nixlore.dev>
In-Reply-To: <432957.patch.1b0981b3cbf6@nixpkgs.nixlore.dev>
References: <432957@nixpkgs.nixlore.dev> <432957.patch.1b0981b3cbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432957#discussion_r2410565636
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -13,114 +13,157 @@ let
> [...]
> +              then
> +                map (outName: drv.${outName}) drv.meta.outputsToInstall
> +              else
> +                [ drv ]
> +            )
> +            # Add any extra outputs specified by the caller of `buildEnv`.
> +            ++ lib.filter (p: p != null) (
> +              builtins.map (outName: drv.${outName} or null) finalAttrs.extraOutputsToInstall

`map` is in the prelude, so you can do this (as the original does):

```suggestion
              map (outName: drv.${outName} or null) finalAttrs.extraOutputsToInstall
```
