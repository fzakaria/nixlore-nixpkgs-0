From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Wed, 03 Sep 2025 08:28:21 +0000
Message-ID: <437197.rc2318193892@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318193892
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

> we want `emacsPackages` (`emacs.pkgs`, actually) to appear on search.nixos.org.

I think it's not possible to have `emacs.pkgs` appear in the search. That's because `nix-env` will never recurse into a derivation, here `emacs`. So this will never happen.

> `emacsPackages` is a deprecated alias of `emacs.pkgs` and we want to keep it deprecated and remove it in the future.

As a consequence, this doesn't make sense to me. A lot of other package sets do the same thing, we have:
- `postgresqlPackages = postgresql.pkgs`
- `python313.pkgs = python313Packages`
- `sbclPackages = sbcl.pkgs`
- `perl540Packages = perl540.pkgs`
- ...

This is a common pattern to deal with exactly the above problem.

> `emacs.pkgs` is not built on hydra for now.
> [vs]
> In addition, it would be great if we can add `emacs.pkgs` to CI's eval check

This is currently hard / impossible to do. CI's Eval is based on reproducing hydra's rebuilds.

---

I think we should certainly undeprecate `emacsPackages`. This is the only sensible way right now to have these packages appear in the nixos search, which they currently do. This is the public interface, so this should not be a "deprecated alias, to be removed", but instead a "well supported alias, to be kept", like for all the other package sets. Such an alias should **not** be behind `allowAliases` for obvious reasons.

As for this PR, I suggest we move `emacsPackages` back into `all-packages.nix`, but don't `recurseInto` it, yet.
