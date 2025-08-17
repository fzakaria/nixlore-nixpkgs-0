From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eglot-booster: init at 0-unstable-2025-07-16
Date: Sun, 17 Aug 2025 11:49:36 +0000
Message-ID: <434002.rc2280847768@nixpkgs.nixlore.dev>
In-Reply-To: <434002.patch.1b3bdd450f65@nixpkgs.nixlore.dev>
References: <434002@nixpkgs.nixlore.dev> <434002.patch.1b3bdd450f65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434002#discussion_r2280847768
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eglot-booster/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  passthru.updateScript = unstableGitUpdater { };
> +
> +  postPatch = ''
> +    substituteInPlace eglot-booster.el \
> +      --replace "executable-find \"emacs-lsp-booster\"" \
> +                "executable-find \"${lib.getExe emacs-lsp-booster}\""
> +  '';

There are many string literals `"emacs-lsp-booster"` in `eglot-booster`.  I am not sure if it is enough to change only one string literal.  Maybe it is better to do it in a future PR so that we can get this PR merged sooner.
