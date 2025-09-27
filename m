From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Sat, 27 Sep 2025 02:49:58 +0000
Message-ID: <445674.rc2383786784@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2373936196@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2373936196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2383786784
X-GitHub-Login: magicquark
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

Noted. I have revised the PR to provide the requirements from Nixpkgs, as suggested.
