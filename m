From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Sun, 28 Sep 2025 03:41:31 +0000
Message-ID: <445674.rc2384463778@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2383816308@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2383816308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2384463778
X-GitHub-Login: magicquark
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

Ahh, I see. I have done as you proposed.
