From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: _ prefix attribute names that would need quoting
Date: Mon, 24 Nov 2025 12:18:53 +0000
Message-ID: <453366.rc2556078903@nixpkgs.nixlore.dev>
In-Reply-To: <453366.patch.8780e5b41f89@nixpkgs.nixlore.dev>
References: <453366@nixpkgs.nixlore.dev> <453366.patch.8780e5b41f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453366#discussion_r2556078903
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -2110,3 +2122,25 @@ builtins.intersectAttrs super {
> [...]
> +    (
> +      old:
> +      let
> +        new = "_" + old;
> +      in
> +      {
> +        name = old;
> +        value = lib.warnOnInstantiate "haskell.package.*.${old} has been renamed to haskell.packages.*.${new}" self.${new};

```suggestion
        value = lib.warnOnInstantiate "haskell.packages.*.${old} has been renamed to haskell.packages.*.${new}" self.${new};
```
