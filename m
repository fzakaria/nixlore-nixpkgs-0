From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 21:43:50 +0000
Message-ID: <598551.rc4848169264@nixpkgs.nixlore.dev>
In-Reply-To: <598551.rc4838304388@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.rc4838304388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4848169264
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208214350.J9FUl26VGo1-F2kFWBpgyRoJiscH4i1med4aJGUrqZA@z>

> diff --git a/pkgs/by-name/gn/gn/package.nix b/pkgs/by-name/gn/gn/package.nix
> @@ -27,19 +27,16 @@ stdenv.mkDerivation {
> [...]
>      postCheckout = ''
>        pushd "$out"
>        mkdir .nix-files
>        git rev-parse --short=12 HEAD > .nix-files/REV_SHORT
> -      git describe --match initial-commit | cut -d- -f3 > .nix-files/REV_NUM
> +      # Resemble the following `git describe` command but without fetchTags:
> +      #   git describe --match initial-commit | cut -d- -f3 > .nix-files/REV_NUM
> +      # Subtract by one to exclude initial-commit.

That `git describe` command was translated from the upstream Python source, not just part of our history.
I'll rephrase the comment to clarify why we do so.

Since the official source is not browsable, the following code block is from a fork found on GitHub:

https://github.com/JiauZhang/gn/blob/487f8353f15456474437df32bb186187b0940b45/build/gen.py#L247-L276
