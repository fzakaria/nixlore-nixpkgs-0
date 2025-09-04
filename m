From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 12:54:40 +0000
Message-ID: <437197.rc2322031691@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2322031691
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


> The public interface is, what the users should be using. It makes _zero_ sense to me, to:
> 
>     * Show `emacsPackages` in the search results, but
> 
>     * require every user to use `emacs.pkgs`


Agreed.

Since users should not be using `emacsPackages`, we have to remove `emacsPackages` from search results, I guess?

> The search is the documentation of the public interface. Everybody seeing emacsPackages in the search, will use it. Nobody is going to use emacs.pkgs.

The [manual][1] is also a public interface.  Don't you agree?  Everybody seeing `emacs.pkgs` in the manual, will use it.  They will ignore the `emacsPackages` in the search result because
1. They do not know how to use emacsPackages.
2. They do not need to use emacsPackages.
3. They would prefer the manual over the search result.

Just in case it is not clear, `environment.systemPackages = [ emacsPackages.magit ]` is wrong if you do not choose `emacs` as your Emacs.  Currently, `emacs-pgtk` and `emacs-gtk3` are also popular choices.

> If we just remove it in packages-config.nix, it will disappear from the search results. That's not what anyone wants.

I think removing it or not should be decided by the Emacs team, instead of the CI team.

Not removing `emacsPackages` is confusing to users and may make users do wrong things.  On the contrary, the only benefit of removing it, for now, is to clear the deprecation state.  It is unfortunate, but I think removing it is the way to go.


[1]: https://nixos.org/manual/nixpkgs/unstable/#sec-emacs
