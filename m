From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Thu, 25 Sep 2025 06:05:55 +0000
Message-ID: <445674.rc2377849632@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2373936196@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2373936196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2377849632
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

> add all dependencies of cask from Nixpkgs

To be clear, all dependencies refer to the dependency **closure**, i.e., not only the direct dependencies of cask.
