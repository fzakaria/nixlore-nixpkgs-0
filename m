From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:08:24 +0000
Message-ID: <442066.rc2366269725@nixpkgs.nixlore.dev>
In-Reply-To: <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.patch.8fad5a400674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366269725
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -309,17 +321,18 @@ rec {
> [...]
> -    # which is used by nix-env and ofborg to filter out packages that don't evaluate.
> -    # This way we're forced to fix such errors in Nixpkgs,
> -    # which is especially relevant with allowAliases = false
> +    # These need to be abort so they can't be caught with `builtins.tryEval`,
> +    # which is used by nix-env and CI to filter out packages that don't evaluate.
> +    # This way we're forced to fix such errors in Nixpkgs.
> +    if aliasArgs != { } then
> +      abort "lib.customisation.callPackageWith: ${aliasError}"

If we made aliases become `throw`s when `!config.allowAliases`, would we need this? i.e., they would be filtered out by CI, but would it also just filter out packages that use those aliases? (Just thinking about if we can minimize the number of places that have to know about aliases, for both cleanliness and performance.)
