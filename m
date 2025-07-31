From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Thu, 31 Jul 2025 09:30:51 +0000
Message-ID: <426156.rc2244858486@nixpkgs.nixlore.dev>
In-Reply-To: <426156.patch.417827da0361@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.patch.417827da0361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2244858486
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

This fails when `enabledApps` is an empty list.  It easy to support this case by checking if the path exist before `cp` or `ln`.

Building `emacs-eaf/emacs-application-framework` with no app probably is not a common use case.  However, it can be used as a CI check for `emacs-eaf/emacs-application-framework` itself.  Since it is easy to support this, I think we should do it.
