From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 16:33:19 +0000
Message-ID: <434501.rc2280943625@nixpkgs.nixlore.dev>
In-Reply-To: <434501.rc2280939107@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.rc2280939107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2280943625
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-config.nix b/pkgs/top-level/packages-config.nix
> @@ -10,10 +10,6 @@
>      super:
>      with super;
>      lib.mapAttrs (_: set: recurseIntoAttrs set) {
> -      # emacsPackages is an alias for emacs.pkgs
> -      # Re-introduce emacsPackages here so that emacs.pkgs can be searched.
> -      emacsPackages = emacs.pkgs;
> -

I don't understand the conclusion, tbh. Maybe your sentence is missing a "not"? I still wouldn't agree with it, but it would at least make more sense.

This file (`packages-config.nix`) sets `allowAliases = false`. This means that aliases will by default not show up. If `emacsPackages` is an alias - it won't show up. But `emacs.pkgs` is an attribute on a derivation, so won't be recursed into either. That means the emacs packages are not showing up anywhere this way.

Also consider:

```
nix-repl> emacsPackages.recurseForDerivations
error: attribute 'recurseForDerivations' missing
       at «string»:1:1:
            1| emacsPackages.recurseForDerivations
             | ^
```

(even if the alias was considered, or `emacsPackages` was not an alias to begin with, it still wouldn't recurse into that attrset)
