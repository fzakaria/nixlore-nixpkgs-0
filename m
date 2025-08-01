From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Fri, 01 Aug 2025 04:20:59 +0000
Message-ID: <426156.rc2246862927@nixpkgs.nixlore.dev>
In-Reply-To: <426156.rc2244860196@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.rc2244860196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2246862927
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/emacs-application-framework/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +
> +    NATDIR=$out/share/emacs/native-lisp
> +    cp -r "${appsDrv}/share/emacs/native-lisp/." \
> +          $NATDIR/
> +
> +    mkdir -p $out/bin/
> +    for item in ${depsBin}/bin/*; do
> +        ln -s $(readlink -mn $item) \

Why not `-f` or `-e`?

---

I think `Read the final target of the symbolic link` is what `readlink` does so it does not bring more info.  I think `Some symbolic links point to another symbolic link` is more suitable in the comment because it explains why `-m` is needed here.
