From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Wed, 03 Sep 2025 08:47:36 +0000
Message-ID: <437197.rc2318255688@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318255688
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -827,7 +827,6 @@ mapAliases {
>    emacsMacport = emacs-macport; # Added 2023-08-10
>    emacsNativeComp = emacs; # Added 2022-06-08
>    emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
> -  emacsPackages = emacs.pkgs; # Added 2025-03-02

> > we want `emacsPackages` (`emacs.pkgs`, actually) to appear on search.nixos.org.
> 
> I think it's not possible to have `emacs.pkgs` appear in the search. That's because `nix-env` will never recurse into a derivation, here `emacs`. So this will never happen.

FYI, it is happening now.  They indeed can be searched by `nix-env` and `search.nixos.org`.  See https://search.nixos.org/packages?channel=25.05&query=emacsPackages.magit


> > `emacsPackages` is a deprecated alias of `emacs.pkgs` and we want to keep it deprecated and remove it in the future.
> 
> As a consequence, this doesn't make sense to me. A lot of other package sets do the same thing, we have:
> 
>     * `postgresqlPackages = postgresql.pkgs`
> 
>     * `python313.pkgs = python313Packages`
> 
>     * `sbclPackages = sbcl.pkgs`
> 
>     * `perl540Packages = perl540.pkgs`
> 
>     * ...
> 
> 
> This is a common pattern to deal with exactly the above problem.

The problem of `emacsPackages` is that we have many variants of Emacs.  Each variant has its own package set but `emacsPackages` can only be one package set.  Other ecosystems have only one or two main interpreter/compiler, so the issue may not be important there.

For now, we have `emacs`, `emacs-nox`, `emacs-gtk3` and `emacs-pgtk`.  If we choose to use `emacsPackages`, then I think we should also have `emacsNoxPackages`, `emacsGtk3Packages` and `emacsPgtkPackages`.  `emacs` is not special, it is just one variant of many.  Having only `emacsPackages` is confusing for users.  But many `emacs*Packages` will causes very similar results in the search result, which is not good I think.

> CI's Eval is based on reproducing hydra's rebuilds.

As I said before, CI's eval is not the same as hydra rebuilds.

> I think we should certainly undeprecate emacsPackages. This is the only sensible way right now to have these packages appear in the nixos search, which they currently do.

I do not understand this contradictory sentence.  Currently, `emacsPackages` is a deperated alias.  And these packages do appear in the search.  So undeprecating `emacsPackages` is not the only sensible way.
