From: "thattemperature" <thattemperature@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.eaf: init at 0-unstable-2025-07-26
Date: Fri, 01 Aug 2025 04:08:12 +0000
Message-ID: <426156.rc2246852757@nixpkgs.nixlore.dev>
In-Reply-To: <426156.rc2238671661@nixpkgs.nixlore.dev>
References: <426156@nixpkgs.nixlore.dev> <426156.rc2238671661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426156#discussion_r2246852757
X-GitHub-Login: thattemperature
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

This idea is nice, but I do not think put `python3` into `bin/` is good. Some other Emacs packages, like lsp-bridge and holo-layer, also need python3 environment, while the python package dependencies are different. For now, each package use its own python environment in "patch" way, which works well. But `bin` can only contain one `python3`, which will make EAF "prior" to other packages. I think it is not elegant.
