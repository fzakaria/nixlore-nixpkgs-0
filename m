From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: Add rootDir argument
Date: Thu, 07 Aug 2025 13:35:28 +0000
Message-ID: <427165.rc2260362754@nixpkgs.nixlore.dev>
In-Reply-To: <427165.patch.3985afc65c20@nixpkgs.nixlore.dev>
References: <427165@nixpkgs.nixlore.dev> <427165.patch.3985afc65c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427165#discussion_r2260362754
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -348,6 +356,23 @@ clone_user_rev() {
> [...]
> +
> +    # nix>=2.20 rejects adding symlinked paths to the store, so use realpath
> +    # to resolve to a physical path. https://github.com/NixOS/nix/issues/11941
> +    tmpPath="$(realpath "$(mktemp -d --tmpdir git-checkout-tmp-XXXXXXXX)")"
> +    exit_handlers+=(remove_tmpPath)
> +
> +    tmpOut="$tmpPath/$storePathName"
> +    tmpClone="$tmpPath/clone"

I think it's possible that `$storePathName` could be `clone`, in which case these two values will be the same. That will cause a failure later when running the `mv "$tmpClone" "$tmpOut"` or `mv "$tmpClone/$rootDir" "$tmpOut"` commands.

I'd suggest either (a) using `mktemp` to create two separate temporary directories, or (b) creating `"$tmpPath/out"` and setting `tmpOut` to be `$tmpPath/out/$storePathName`.
