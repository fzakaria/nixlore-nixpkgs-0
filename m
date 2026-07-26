From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc-cli: test lua and server features are enabled by default
Date: Sun, 26 Jul 2026 14:44:15 +0000
Message-ID: <540913.rc3652732056@nixpkgs.nixlore.dev>
In-Reply-To: <540913.patch.155c8dea99a8@nixpkgs.nixlore.dev>
References: <540913@nixpkgs.nixlore.dev> <540913.patch.155c8dea99a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540913#discussion_r3652732056
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -404,6 +404,14 @@ builtins.intersectAttrs super {
>      postInstall = ''
>        ${drv.postInstall or ""}
>        ln -s "''${!outputBin}/bin/pandoc" "''${!outputBin}/bin/pandoc-server"
> +    ''
> +    # Assert the lua and server features are enabled by default, so a future
> +    # toolchain change can't silently drop them without failing the build:
> +    # https://github.com/NixOS/nixpkgs/issues/540900

Unnecessary extra detail

```suggestion
    # Assert the lua and server features are enabled by default
    # c.f. https://github.com/NixOS/nixpkgs/issues/540900
```
