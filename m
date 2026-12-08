From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 10:06:50 +0000
Message-ID: <598551.rc4839064745@nixpkgs.nixlore.dev>
In-Reply-To: <598551.rc4838147731@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.rc4838147731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4839064745
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208100650.x_PsGQKm88lCgFGhewtb5vt61rCumxdzq6Xe8EuhXbc@z>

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

It should read "The given `tag` is fetched when `leaveDotGit == false`."
