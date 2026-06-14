From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.jabber: build with OMEMO support
Date: Sun, 14 Jun 2026 19:07:30 +0000
Message-ID: <531487.rc3410073264@nixpkgs.nixlore.dev>
In-Reply-To: <531487.patch.8f6347076c7c@nixpkgs.nixlore.dev>
References: <531487@nixpkgs.nixlore.dev> <531487.patch.8f6347076c7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531487#discussion_r3410073264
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

Ideally we should also delete the unneeded `$out/share/emacs/site-lisp/elpa/jabber-0.11.0/src/jabber-omemo-core.so` since we only need `$out/share/emacs/site-lisp/elpa/jabber-0.11.0/jabber-omemo-core.so`.

Maybe also delete things which seems not useful: `$out/share/emacs/site-lisp/elpa/jabber-0.11.0/src` and `$out/share/emacs/site-lisp/elpa/jabber-0.11.0/Makefile`.

Of course, this can be done in a future PR.
