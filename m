From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: Add update script which updates all variants
Date: Sun, 20 Jul 2025 16:49:42 +0000
Message-ID: <426948.rc2217884879@nixpkgs.nixlore.dev>
In-Reply-To: <426948.rc2217852417@nixpkgs.nixlore.dev>
References: <426948@nixpkgs.nixlore.dev> <426948.rc2217852417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426948#discussion_r2217884879
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -87,14 +88,57 @@ let
> [...]
> +
> +    for d in "''${packages[@]}"; do
> +        nix-shell maintainers/scripts/update.nix \
> +            --argstr commit true \
> +            --argstr skip-prompt true \
> +            --arg get-script 'pkg: pkg.actualUpdateScript or null' \
> +            --argstr package "$d"
> +    done

I adapted to use `_experimental-update-script-combinators` but I don't think it improves it
