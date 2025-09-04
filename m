From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: move emcasPackages back to all-packages.nix
Date: Thu, 04 Sep 2025 13:54:42 +0000
Message-ID: <437197.rc2322264348@nixpkgs.nixlore.dev>
In-Reply-To: <437197.rc2302378513@nixpkgs.nixlore.dev>
References: <437197@nixpkgs.nixlore.dev> <437197.rc2302378513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437197#discussion_r2322264348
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

> I am confused. How do you expect users to use `emacsPackages` when they see them in the search result?

If the correct solution is using `emacs.withPackages`, then I'd argue it doesn't matter whether the search results will show `emacsPackages` or `emacs.pkgs` - it's not a 1:1 match anyway. So the user has to understand that the argument to `withPackages` is the same as the search result.

Note that this is the same for all the other package sets as well. I use `python3.withPackages`, and I look up the packages as `python313Packages` or something like that in the search results. That's far from perfect, but it's the most common thing.

`emacsPackages` being an alias and deprecated is the odd one out here.
