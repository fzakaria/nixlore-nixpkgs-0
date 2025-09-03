From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Wed, 03 Sep 2025 12:22:29 +0000
Message-ID: <437197.rc2318798867@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318798867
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

> What is your definition of public interface?
> 
> By "deprecated alias", I mean users should not ever use `emacsPackages` now.

Exactly this. The public interface is, what the users should be using. It makes *zero* sense to me, to:
- Show `emacsPackages` in the search results, but
- require every user to use `emacs.pkgs`

The search is the documentation of the public interface. Everybody seeing `emacsPackages` in the search, will use it. Nobody is going to use `emacs.pkgs`.

> Compared to postgresqlPackages, another important fact of elisp packages is that there are about 6k packages. Adding 4 package set means adding 24k jobs (each platform) to hydra, which I am [not sure](https://discourse.nixos.org/t/why-is-emacs-lisp-framework-updates-taking-so-long-to-reach-unstable/47416/10?u=linj) the infra team will like.

That's just a matter of whether to recurse into the package set or not, i.e. whether `recurseIntoAttrs` or `dontRecurseIntoAttrs` is used. You can have either of that, even if you have it in all-packages.nix. Putting it in all-packages does *not* automatically mean that it will be built by hydra.

> To be honest, I do not quite understand the motivation of this PR. In other words, what is the problem of the current state of `emacsPackages`?

The original motiviation is two-fold:
- To remove special cases in packages-config and treat all package sets the same way
- The start evaluating (and possibly building) all these package sets.

You have made clear that *building* is currently not an option. From that, I deduced that *evaluating* is *currently* also not an option due to how our CI is set up.

The motivation of this PR, for me, has now shifted, because our original goal was not achievable, yet. For me, the goal is now to "clean up" the current "deprecation situation" with emacsPackages - because it's clearly not going to work to ever remove emacsPackages as outlined above.

> If `emacsPackages` does cause problems, I would prefer removing it in `pkgs/top-level/packages-config.nix ` over moving it back into `all-packages.nix`.

To be clear, emacsPackages does not cause problems in itself, at least none that we can solve right now. If we just remove it in packages-config.nix, it will disappear from the search results. That's not what anyone wants.

Even if we move it back to all-packages now, we would do so *without* recursion. That still means we need to keep it in packages-config, to make sure it still appears in the search results.

So really moving it back to all-packages is now *only* about undeprecating, there is nothing more behind, for now. For now, we can't achieve anything else.
