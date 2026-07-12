From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Sun, 12 Jul 2026 11:44:14 +0000
Message-ID: <540913.rc3566230617@nixpkgs.nixlore.dev>
In-Reply-To: <540913.patch.155c8dea99a8@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev> <540913.patch.155c8dea99a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#discussion_r3566230617
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -400,12 +400,18 @@ builtins.intersectAttrs super {
> [...]
> +      overrideCabal (drv: {
> +        postInstall = ''
> +          ${drv.postInstall or ""}
> +          ln -s "''${!outputBin}/bin/pandoc" "''${!outputBin}/bin/pandoc-server"
> +        '';
> +      }) super.pandoc-cli
> +    )
> +  );

Style & maintainability nit: I don't love having to nest the function calls like this.

We could pipe it:

```suggestion
  pandoc-cli = lib.pipe super.pandoc-cli [
    (overrideCabal (drv: {
      postInstall = ''
        ${drv.postInstall or ""}
        ln -s "''${!outputBin}/bin/pandoc" "''${!outputBin}/bin/pandoc-server"
      '';
    })
    (enableCabalFlag "server")
    (enableCabalFlag "lua")
  ];
```

Which will scale better as flags and/or other pipeline steps are added/removed
