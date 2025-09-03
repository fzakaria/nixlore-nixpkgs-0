From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Wed, 03 Sep 2025 09:04:23 +0000
Message-ID: <437197.rc2318309542@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318309542
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -827,7 +827,6 @@ mapAliases {
>    emacsMacport = emacs-macport; # Added 2023-08-10
>    emacsNativeComp = emacs; # Added 2022-06-08
>    emacsWithPackages = throw "'emacsWithPackages' has been renamed to/replaced by 'emacs.pkgs.withPackages'"; # Converted to throw 2024-10-17
> -  emacsPackages = emacs.pkgs; # Added 2025-03-02

> The problem of `emacsPackages` is that we have many variants of Emacs. Each variant has its own package set but `emacsPackages` can only be one package set. Other ecosystems have only one or two interpreter/compiler, so the issue may not be important there.
> 
> For now, we have `emacs`, `emacs-nox`, `emacs-gtk3` and `emacs-pgtk`. If we choose to use `emacsPackages`, then I think we should also have `emacsNoxPackages`, `emacsGtk3Packages` and `emacsPgtkPackages`. `emacs` is not special, it is just one variant of many. Having only `emacsPackages` is confusing for users. But many `emacs*Packages` will causes very similar results in the search result, which is not good I think.

postgresql has 6 different versions, in two flavors:
- `postgresql12JitPackages`
- `postgresql12Packages`
- `postgresql13JitPackages`
- `postgresql13Packages`
- `postgresql14JitPackages`
- `postgresql14Packages`
- `postgresql15JitPackages`
- `postgresql15Packages`
- `postgresql16JitPackages`
- `postgresql16Packages`
- `postgresql17JitPackages`
- `postgresql17Packages`
- `postgresql18JitPackages`
- `postgresql18Packages`

The `JitPackages` are true aliases, the others are defined in all-packages and appear in the search.

I agree that I don't necessarily *want* all of them to appear there, it would be better to just have `postgresqlPackages` appear there. But that still makes them proper aliases, that will never be deprecated.

We also use `nix-env` for CI's Eval, so the same problem appears here as well: `postgresql.pkgs` just won't be recursed in, same as `emacs.pkgs`. That's why we *need* those.

> > CI's Eval is based on reproducing hydra's rebuilds.
> 
> As I said before, CI's eval is not the same as hydra rebuilds.

CI's Eval is not 100% the same, that's correct. There are subtle difference, but they are *unintended*. The key metric here is the "number of rebuilds", which we set the labels with. This number should match hydra very closely, otherwise it's useless.

Unfortunately, with the current structure, we can't just hack some packages to evaluate manually in for CI's Eval, without having them appear as rebuilds. So if we were to manually add `emacsPackages` to CI's Eval, we would suddenly have huge rebuild numbers on every emacs PR, but these would not match hydra.
