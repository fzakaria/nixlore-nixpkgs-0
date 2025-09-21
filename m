From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.makeAlias: init with by-name support
Date: Sun, 21 Sep 2025 15:43:45 +0000
Message-ID: <442066.rc2366283359@nixpkgs.nixlore.dev>
In-Reply-To: <442066.rc2366269725@nixpkgs.nixlore.dev>
References: <442066@nixpkgs.nixlore.dev> <442066.rc2366269725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442066#discussion_r2366283359
X-GitHub-Login: wolfgangwalther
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

It would still be possible to add aliases to the package arguments, if eval doesn't hit them.

We had this case for `python3Packages`, where this was already tried - somone tried to somehow override `python3Packages` in the python scope with aliases turned on or so, to prevent this from being used - but it didn't work, because Ci is swallowing those errors.

This could be hacked by putting `abort` in that place, I guess - but here I just demonstrated how we could use the structured alias information to implement such a check. This *has* a tiny effect on performance, so we can also entirely leave this part out, if we want to.
