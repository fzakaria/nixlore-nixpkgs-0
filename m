From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.eaf-map: init at 0-unstable-2025-07-04
Date: Sun, 17 Aug 2025 14:53:44 +0000
Message-ID: <434392.rc2280911447@nixpkgs.nixlore.dev>
In-Reply-To: <434392.rc2280842408@nixpkgs.nixlore.dev>
References: <434392@nixpkgs.nixlore.dev> <434392.rc2280842408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434392#discussion_r2280911447
X-GitHub-Login: jian-lin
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

If .nosearch can speed up EAF installed "normally" (not using nix), it's better to add .nosearch to upstream.
