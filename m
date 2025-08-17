From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-map: init at 0-unstable-2025-07-04
Date: Sun, 17 Aug 2025 15:05:10 +0000
Message-ID: <434392.rc2280915363@nixpkgs.nixlore.dev>
In-Reply-To: <434392.rc2280842408@nixpkgs.nixlore.dev>
References: <434392@nixpkgs.nixlore.dev> <434392.rc2280842408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434392#discussion_r2280915363
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-map/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf-map/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +     "*.py"
> +     "*.js"
> +     "src")
> +  '';
> +
> +  postInstall = ''
> +    LISPDIR=$out/share/emacs/site-lisp/elpa/${finalAttrs.ename}-${finalAttrs.melpaVersion}
> +    cp -r node_modules $LISPDIR/

You are right, but the `node_modules` folder is not in the git repository but generated. So the upstream can only change the installation script which is NOT used in Nix derivation. That is, this change in Nix derivation is still necessary.
