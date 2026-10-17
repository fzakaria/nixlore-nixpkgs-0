From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 15:48:14 +0000
Message-ID: <563175.rc4303316921@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4303316921
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -242,6 +293,9 @@ runCommand (lib.appendToName "with-packages" emacs).name
>          --subst-var-by bash ${runtimeShell} \
>          --subst-var-by wrapperSiteLisp "$deps/share/emacs/site-lisp" \
>          --subst-var-by wrapperSiteLispNative "$deps/share/emacs/native-lisp" \
> +        --subst-var-by wrapperSiteData "$deps/share" \

nonblocking:

`wrapperSiteData` is not a very good name to me.  Why is "site" in the name?  What about `wrapperXdgDataDir`?

`wrapperSiteLisp` because it relates to `site-lisp`.

`wrapperSiteLispNative` is bad, IMHO.  `wrapperNativeLisp` should be better.

Note that other related shell and elisp vars, such as `emacsWithPackages_siteData`, should also be renamed at the same time, if we rename `wrapperSiteData`.
