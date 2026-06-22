From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.10.0 -> 0.10.2
Date: Mon, 22 Jun 2026 02:09:07 +0000
Message-ID: <527987.rc3449463772@nixpkgs.nixlore.dev>
In-Reply-To: <527987@nixpkgs.nixlore.dev>
References: <527987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527987#discussion_r3449463772
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keras/default.nix b/pkgs/development/python-modules/keras/default.nix
> @@ -48,6 +49,17 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    # Fix pytree related JaxLayer tests
> +    # Merged upstream: https://github.com/keras-team/keras/pull/22991)
> +    # TODO: remove when updating to the next release
> +    (fetchpatch {
> +      name = "fix-pytree-related-JaxLayer-tests";
> +      url = "https://github.com/keras-team/keras/commit/db8809debe2962092cb696b1938abbdbd0496d6b.patch";
> +      hash = "sha256-DNxAeyvvTE7Gz/JJ7vACxZa3ru/d8mCKOgIAukIvNTE=";
> +    })

This patch doesn't apply: [the version fetched here](https://github.com/keras-team/keras/commit/db8809debe2962092cb696b1938abbdbd0496d6b.patch) and [my (working) vendored version](https://raw.githubusercontent.com/NixOS/nixpkgs/8d1c604520818a1f4a6dbb3fcec2682986df7d60/pkgs/development/python-modules/keras/0001-Fix-pytree-related-JaxLayer-tests-22991.patch) are different because I had to cherry-pick and then resolve conflicts.
