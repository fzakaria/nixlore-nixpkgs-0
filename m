From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Tue, 08 Dec 2026 09:05:10 +0000
Message-ID: <598551.rc4838304388@nixpkgs.nixlore.dev>
In-Reply-To: <598551.patch.6ebf96efcf67@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev> <598551.patch.6ebf96efcf67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#discussion_r4838304388
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208090510.GbnHEPjLrpE0chkqSiy96EOZCbjZ78reUJIpaQjRTPs@z>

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

I think this is useful to explain the change in this commit, so it might belong in the commit message. Without explaining *why* we need to resemble that `describe` command output, though, it's confusing as a code comment that'll be read without the context of what this did before.

I'd explain this with a comment above the entire `postCheckout` hook along the lines of "Store Git metadata that will be injected during the package's `configurePhase`."
