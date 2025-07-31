From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Thu, 31 Jul 2025 09:27:02 +0000
Message-ID: <426156.rc2244849905@nixpkgs.nixlore.dev>
In-Reply-To: <426156.rc2238671661@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.rc2238671661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2244849905
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +          $NATDIR/
> +
> +    mkdir -p $out/bin/
> +    for item in ${depsBin}/bin/*; do
> +        ln -s $(readlink -mn $item) \
> +              $out/bin/$(basename $item)
> +    done
> +  '';

The idea is to treat `emacs-eaf/emacs-application-framework` and apps equally and build each of them with a derivation (`melpaBuild`).  Then, we use another derivation for wrapping.  In that wrapper derivation, all we do is to symlink needed files of `emacs-eaf/emacs-application-framework` and apps to the right place.
