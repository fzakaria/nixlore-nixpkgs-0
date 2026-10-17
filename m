From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 16:16:58 +0000
Message-ID: <563175.rc4303426056@nixpkgs.nixlore.dev>
In-Reply-To: <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.patch.569e3181317d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4303426056
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.nix b/pkgs/applications/editors/emacs/build-support/wrapper.nix
> @@ -42,191 +43,241 @@ let
> [...]
> +          (funcall restore-load-path
> +                   "EMACSLOADPATH" "emacsWithPackages_siteLisp")
> +          (funcall restore-load-path
> +                   "EMACSNATIVELOADPATH" "emacsWithPackages_siteLispNative"))
> +
> +        ;; Undo the wrapper's XDG_DATA_DIRS addition so it is not propagated
> +        ;; to subprocesses.  Preserve the caller's directories and distinguish
> +        ;; an originally unset variable from an explicitly empty one.

>  distinguish an originally unset variable from an explicitly empty one

Why do you distinguish them?  What use case needing this do you have in mind?

According to [XDG spec][1], being empty and being unset are the same.

[1]: https://specifications.freedesktop.org/basedir/latest/#variables

>  If $XDG_DATA_DIRS is either not set or empty, a value equal to /usr/local/share/:/usr/share/ should be used.

Regardless of that, probably we can extend/reuse `restore-load-path` to support XDG_DATA_DIRS.  It handles PATH-like variables.  If we do so, we should rename it to something like `restore-path`?

PATH-like variables, such as XDG_DATA_DIRS, have a structure.  I think it is better to use that structure when manipulating them, instead of manipulating them as strings.
