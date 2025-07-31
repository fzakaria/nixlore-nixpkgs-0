From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Thu, 31 Jul 2025 08:27:47 +0000
Message-ID: <426156.rc2244715623@nixpkgs.nixlore.dev>
In-Reply-To: <426156.rc2238761903@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.rc2238761903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2244715623
X-GitHub-Login: thattemperature
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/eaf/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +    cp -r "${appsDrv}/share/emacs/native-lisp/." \
> +          $NATDIR/
> +
> +    mkdir -p $out/bin/
> +    for item in ${depsBin}/bin/*; do
> +        ln -s $(readlink -mn $item) \
> +              $out/bin/$(basename $item)
> +    done

The calls of these programs are everywhere in many files, unlike "python3" is only called once. Patching these programs is too complex.
