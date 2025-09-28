From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Sun, 28 Sep 2025 03:42:33 +0000
Message-ID: <445674.rc2384464203@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2383826149@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2383826149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2384464203
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -47,13 +68,16 @@ melpaBuild (finalAttrs: {
> [...]
> -    lispdir=$out/share/emacs/site-lisp/elpa/cask-${finalAttrs.melpaVersion} \
> -      substituteAllInPlace bin/cask
> +    export lispdir=$out/share/emacs/site-lisp/elpa/cask-${finalAttrs.melpaVersion}
> +    substituteAllInPlace bin/cask
> +
> +    substituteInPlace cask-bootstrap.el \
> +      --replace "@deps-mod@" "${deps-mod}" \
> +      --replace "@load-path-mod@" "${load-path-mod}"

I see. Change made.
