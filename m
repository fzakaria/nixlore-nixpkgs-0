From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Thu, 31 Jul 2025 09:31:35 +0000
Message-ID: <426156.rc2244860196@nixpkgs.nixlore.dev>
In-Reply-To: <426156.patch.417827da0361@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.patch.417827da0361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2244860196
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

Why are `-m` and `-n` needed here?  Maybe add a comment for them.
