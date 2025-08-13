From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-browser: init at 0-unstable-2025-06-14
Date: Wed, 13 Aug 2025 09:25:56 +0000
Message-ID: <432986.rc2272687664@nixpkgs.nixlore.dev>
In-Reply-To: <432986.patch.13ee3f55f132@nixpkgs.nixlore.dev>
References: <432986@nixpkgs.nixlore.dev> <432986.patch.13ee3f55f132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432986#discussion_r2272687664
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-browser/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  postInstall = ''
> +    LISPDIR=$out/share/emacs/site-lisp/elpa/${finalAttrs.ename}-${finalAttrs.melpaVersion}
> +    cp -r node_modules $LISPDIR/
> +  '';
> +
> +  passthru = {
> +    updateScript = nix-update-script { };

Doc about how to run update scripts: https://github.com/NixOS/nixpkgs/blob/c9bd50a653957ee895ff8b6936864b7ece0a7fb6/pkgs/README.md?plain=1#L986

Args accepted by `nix-update` can be found [here](https://github.com/Mic92/nix-update).

```suggestion
    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
```
