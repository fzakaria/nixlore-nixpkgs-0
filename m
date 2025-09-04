From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 13:25:40 +0000
Message-ID: <437197.rc2322152174@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2322152174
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

> But since emacsPackages was explicitly added to packages-config, I assumed that the Emacs team would want to have it search-able?  I don't see a reason why that shouldn't be the case.

Before, I never thought search results as public interface.  After I know that, I will try to make that interface be consistent with public interfaces in other places.  When consistency is not possible, removing it from search results is better than inconsistency.

> I'm not sure about that, no.

I am confused.  How do you expect users to use `emacsPackages` when they see them in the search result?




> Other package sets normally do something like `environment.systemPackages = [ (emacs.withPackages (ps: [ ps.magit ])) ]`. That's because these packages don't really work on their own, and need to be hooked up with their interpreter as "one environment" anyway.

Your code is supported and is the code we want users to use.  As I mentioned [before][1] or mentioned in the [manual][2].

Before we had `emacs.pkgs`, `environment.systemPackages = [ emacsPackages.magit ]` is the only way to use elisp packages.  Support for that is kept for backward compatibility.  I mention this usage to show that keeping `emacsPackages` around is harmful.

> Surely emacs users want to be able to search these packages

Being an Emacs user, I almost never use search for elisp packages.  I think there are several reasons:
1. It is predictable that what elisp packages are included in Nixpkgs: all packages from popular package repos such as GNU ELPA, GNU-devel ELPA, non-GNU ELPA, non-GNU-devel ELPA and MELPA.  In addition, a few manually added elisp packages are included in Nixpkgs.
2. Since the right usage is like `emacs.pkgs.withPackages (ps: [ ps.magit ])`, it is more natural to use `nix repl` to experiment with Emacs things.

[1]: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2318340432
[2]: https://nixos.org/manual/nixpkgs/unstable/#sec-emacs
