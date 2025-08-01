From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Fri, 01 Aug 2025 04:11:19 +0000
Message-ID: <426156.rc2246855086@nixpkgs.nixlore.dev>
In-Reply-To: <426156.rc2244860196@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.rc2244860196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2246855086
X-GitHub-Login: thattemperature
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

Some symbolic links point to another symbolic link, so I use `-m` to get the final target. And I found that `-n` is unnecessary, I have removed it.
