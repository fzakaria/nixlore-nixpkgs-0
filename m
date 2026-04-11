From: "fuzy112" <fuzy112@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.liberime: add build step to compile dynamic module
Date: Sat, 11 Apr 2026 05:49:56 +0000
Message-ID: <508348.rc3067659839@nixpkgs.nixlore.dev>
In-Reply-To: <508348.rc3064887781@nixpkgs.nixlore.dev>
References: <508348@nixpkgs.nixlore.dev> <508348.rc3064887781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508348#discussion_r3067659839
X-GitHub-Login: fuzy112
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -1401,6 +1401,30 @@ let
> [...]
> +              buildInputs = prevAttrs.buildInputs ++ [
> +                pkgs.librime
> +              ];
> +              postBuild =
> +                prevAttrs.postBuild or ""
> +                + "\n"
> +                + ''
> +                  make SUFFIX=${libExt}

Added `pkgs.which` to `nativeBuildInputs` to resolve the detection failure.
