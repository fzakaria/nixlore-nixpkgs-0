From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 08:57:29 +0000
Message-ID: <598551.rc4838219480@nixpkgs.nixlore.dev>
In-Reply-To: <598551.patch.6ebf96efcf67@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.patch.6ebf96efcf67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4838219480
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208085729.-2Ovh-L0NdXAwXImdEcugfM9Z_zXGpV2EGk4eqUSdOQ@z>

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -25,14 +25,22 @@ stdenv.mkDerivation {
> [...]
> +    postCheckout = ''
> +      pushd "$out"
>        mkdir .nix-files
>        git rev-parse --short=12 HEAD > .nix-files/REV_SHORT
>        git describe --match initial-commit | cut -d- -f3 > .nix-files/REV_NUM
> -      find "$out" -name .git -print0 | xargs -0 rm -rf
> +      cat .nix-files/REV_NUM
> +      rm -rf .git

This line should be unnecessary given `leaveDotGit = false`.
