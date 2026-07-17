From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Fri, 17 Jul 2026 12:36:54 +0000
Message-ID: <540913.rc3603183455@nixpkgs.nixlore.dev>
In-Reply-To: <540913.rc3566236986@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev> <540913.rc3566236986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#discussion_r3603183455
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -400,12 +400,18 @@ builtins.intersectAttrs super {
> [...]
> -    '';
> -  }) super.pandoc-cli;
> +  # Manually set the `lua` and `server` Cabal flags so they can't be silently dropped:
> +  # https://github.com/NixOS/nixpkgs/issues/540900
> +  pandoc-cli = enableCabalFlag "lua" (
> +    enableCabalFlag "server" (
> +      overrideCabal (drv: {
> +        postInstall = ''

Ah, yes. We ran into the same issue with the nixfmt package: https://github.com/NixOS/nixpkgs/blob/840dbf16cf78ddd86383d55a3beefa44df86cfd9/pkgs/by-name/ni/nixfmt/package.nix#L17-L19

There, we used a separate `overrideAttrs` to set `doInstallCheck` and `installCheckPhase`, but what you have is reasonable too.

It'd be nice to explicitly call this out though, e.g. with a comment like:
```nix
# FIXME: `overrideCabal` does not allow configuring `installCheckPhase`, so use `postInstall`
```
