From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.jabber: build with OMEMO support
Date: Sun, 14 Jun 2026 19:03:28 +0000
Message-ID: <531487.rc3410067809@nixpkgs.nixlore.dev>
In-Reply-To: <531487.patch.8f6347076c7c@nixpkgs.nixlore.dev>
References: <531487@nixpkgs.nixlore.dev> <531487.patch.8f6347076c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531487#discussion_r3410067809
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-common-overrides.nix
> @@ -20,5 +20,21 @@ in
> [...]
> +
> +    # We need to run this in postInstall for package directory to become available
> +    postInstall =
> +      (old.postInstall or "")
> +      + "\n"
> +      + ''
> +        pushd $out/share/emacs/site-lisp/elpa/jabber-**/src
> +        make CC=$CC

Adding `CC=$CC` so that it works when the compiler is not [gcc][1].  For example, darwin uses clang.

[1]: https://codeberg.org/emacs-jabber/emacs-jabber/src/commit/84490cad31e993e0ad95c5dadee4309a747cc397/src/Makefile#L1
