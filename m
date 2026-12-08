From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 08:50:50 +0000
Message-ID: <598551.rc4838147731@nixpkgs.nixlore.dev>
In-Reply-To: <598551.patch.671def7ec40d@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.patch.671def7ec40d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4838147731
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208085050.-qfW-afiaJTm-ypIbt4Dn4GE_j1YWIdRrsWADDvkaN4@z>

> diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
> @@ -67,18 +67,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      git reset --mixed HEAD
> -      cmake -DGENERATE_OTTDREV=ON -P cmake/scripts/FindVersion.cmake
> -      rm -rf .git
> +    postCheckout = ''
> +      # Keep the CWD for subsequent nix-prefetch-git commands
> +      (
> +        cd "$out"
> +        # When the `tag` argument is passed to to `fetchgit` and `leaveDotGit == false`

This comment doesn't make sense to me. Possibly it's the first half of a sentence that didn't get completed?

You also have a typo: "to to".
