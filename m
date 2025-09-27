From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Sat, 27 Sep 2025 03:50:19 +0000
Message-ID: <445674.rc2383816308@nixpkgs.nixlore.dev>
In-Reply-To: <445674.patch.0749d7abed04@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.patch.0749d7abed04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2383816308
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0001-cask-bootstrap.diff b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/0001-cask-bootstrap.diff
> @@ -0,0 +1,48 @@
> [...]
> +-    ;; package-build depends on cl-lib
> +-    (unless package-archive-contents
> +-      (package-refresh-contents))
> +-    (package-install 'cl-lib))
> +-  (require 'package-build)
> ++;; Add nix store paths for dependencies to the load-path.
> ++@load-path-mod@
> ++(let ((deps '(@deps-mod@ cl-lib eieio)))

Some builtin dependencies like `cl-lib` are `null` in nixlang.  Some builtins dependencies like `eieio` are not available in nixlang because they are not available on any ELPA.

I think they should be added at the nixlang side for better readability, i.e., added to `deps-mod` in `package.nix`.
