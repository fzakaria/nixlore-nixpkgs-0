From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.jabber: build with OMEMO support
Date: Sun, 14 Jun 2026 01:09:50 +0000
Message-ID: <531487.rc3408842891@nixpkgs.nixlore.dev>
In-Reply-To: <531487.rc3408815566@nixpkgs.nixlore.dev>
References: <531487@nixpkgs.nixlore.dev> <531487.rc3408815566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531487#discussion_r3408842891
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix
> @@ -43,6 +43,28 @@ let
> [...]
>        overrides = self: super: {
>          # keep-sorted start block=yes newline_separated=yes
> +        jabber = super.jabber.overrideAttrs (old:
> +          let picomemo = pkgs.fetchFromGitHub {
> +                owner = "mierenhoop";
> +                repo = "picomemo";
> +                # taken from https://codeberg.org/emacs-jabber/emacs-jabber/src/commit/95ef56dbed40c1ccc51facfb25f84108b3208cb6/Makefile#L80
> +                rev = "7ac189ad2461d99b765abcc28e8439e81a047bc8";

It seems `jabber` version is not tightly coupled with `picomemo` version/commit so it would be good to package `picomemo` as a separated nix package.  In the currently implementation, `picomemo` is unlikely to be updated in the future, which is not good.  As a separated package, our update bot can create update PR for `picomemo` and ping you for test and merge.
