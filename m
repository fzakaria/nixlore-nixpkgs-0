From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Wed, 24 Sep 2025 03:17:45 +0000
Message-ID: <445674.rc2373943117@nixpkgs.nixlore.dev>
In-Reply-To: <445674.patch.d9734a731a16@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.patch.d9734a731a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2373943117
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -51,9 +53,9 @@ melpaBuild (finalAttrs: {
>        substituteAllInPlace bin/cask
>    '';
>  
> -  # TODO: use installBin as soon as installBin arrives Master branch
>    postInstall = ''
> -    install -D -t $out/bin bin/cask
> +    installBin bin/cask
> +    cp -R ${finalAttrs.src}/package-build $out/share/emacs/site-lisp/elpa/cask-${finalAttrs.melpaVersion}/

As I said above, your patch uses vendored dependencies or installs them using `package.el`.  So dependencies from Nixpkgs are not needed.  Please remove `packageRequires`.
