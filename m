From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs.pkgs.jabber: build with OMEMO support
Date: Sun, 14 Jun 2026 01:18:57 +0000
Message-ID: <531487.rc3408850487@nixpkgs.nixlore.dev>
In-Reply-To: <531487.r4492255810@nixpkgs.nixlore.dev>
References: <531487@nixpkgs.nixlore.dev> <531487.r4492255810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531487#discussion_r3408850487
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/nongnu-packages.nix
> @@ -43,6 +43,28 @@ let
> [...]
> +            # We need to run this in postInstall for package directory to become available
> +            postInstall =
> +              (old.postInstall or "")
> +              + "\n"
> +              + ''
> +                cp -R ${picomemo}/** $out/share/emacs/site-lisp/elpa/jabber-**/src/picomemo
> +                cd $out/share/emacs/site-lisp/elpa/jabber-**/src
> +                make

We only need to build the dynamic module, but the default make target does too much.
