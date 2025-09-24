From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Wed, 24 Sep 2025 03:13:44 +0000
Message-ID: <445674.rc2373936196@nixpkgs.nixlore.dev>
In-Reply-To: <445674.patch.d9734a731a16@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.patch.d9734a731a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2373936196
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

Your patch uses vendored `package-build` and installs all other dependencies of `cask` using `package.el`, which strictly follows upstream `cask` and should work (though I have not tested it).

However, as a distribution, we prefer not vendoring dependencies.  We should try to make `cask` use `package-build` and other dependencies from Nixpkgs when possible.  After skimming through `cask` source code, I think this can be done by replacing `cask-bootstrap.el` with something like this:

1. add all dependencies of `cask` from Nixpkgs, such as `f` and `package-build`, to `load-path`
2. `require` all dependencies

---

That being said, I am fine with merging your patch since it is an improvement of the current state.
