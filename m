From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: Add update script which updates all variants
Date: Sun, 20 Jul 2025 14:56:18 +0000
Message-ID: <426948.rc2217852417@nixpkgs.nixlore.dev>
In-Reply-To: <426948.patch.cd0302fe37df@nixpkgs.nixlore.dev>
References: <426948@nixpkgs.nixlore.dev> <426948.patch.cd0302fe37df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426948#discussion_r2217852417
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

Do you think the `_experimental-update-script-combinators` could be used instead of this manual script?

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/combinators.nix.

(If not, it would be interesting to understand why, so that these combinators could be improved, I guess)
