From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Thu, 10 Dec 2026 20:21:41 +0000
Message-ID: <598551.rc4878665367@nixpkgs.nixlore.dev>
In-Reply-To: <598551.rc4876878107@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.rc4876878107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4878665367
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -25,14 +25,21 @@ stdenv.mkDerivation {
> [...]
> +      # Resemble the upstream-provided `git describe` command:
> +      #   git describe --match initial-commit | cut -d- -f3
> +      # by counting revisions to avoid the non-reproducible `fetchTags = true`.
> +      # Subtract by one to exclude initial-commit.
> +      # See the function `GenerateLastCommitPosition()` in the source file `build/gen.py`.
> +      revCount=$(git rev-list --count HEAD)
> +      echo "$((revCount-1))" > .nix-files/REV_NUM
> +      cat .nix-files/REV_NUM

Dropped.
