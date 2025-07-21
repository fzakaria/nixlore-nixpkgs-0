From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: Add update script which updates all variants
Date: Mon, 21 Jul 2025 10:45:18 +0000
Message-ID: <426948.rc2218809268@nixpkgs.nixlore.dev>
In-Reply-To: <426948.rc2217852417@nixpkgs.nixlore.dev>
References: <426948@nixpkgs.nixlore.dev> <426948.rc2217852417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426948#discussion_r2218809268
X-GitHub-Login: wolfgangwalther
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

I had to play around a little bit with it myself and I see the complexity here is in getting the commit messages for each update and then squashing them together into a single commit. The combinators don't help with that immediately.
