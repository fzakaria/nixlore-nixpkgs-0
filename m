From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Sun, 12 Jul 2026 11:48:47 +0000
Message-ID: <540913.rc3566236986@nixpkgs.nixlore.dev>
In-Reply-To: <540913.patch.155c8dea99a8@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev> <540913.patch.155c8dea99a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#discussion_r3566236986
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

> * installCheck asserting `pandoc --version` reports `+lua`, so any future toolchain change that silently drops the feature fails CI.
> --- https://github.com/NixOS/nixpkgs/issues/540900#issuecomment-4949149487

I agree that an `installCheckPhase` assertion would be valuable if we want to ensure these features are always available
