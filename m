From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: Add rootDir argument
Date: Thu, 07 Aug 2025 13:37:49 +0000
Message-ID: <427165.rc2260368848@nixpkgs.nixlore.dev>
In-Reply-To: <427165.patch.3985afc65c20@nixpkgs.nixlore.dev>
References: <427165@nixpkgs.nixlore.dev> <427165.patch.3985afc65c20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427165#discussion_r2260368848
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -451,8 +477,13 @@ export GIT_CONFIG_NOSYSTEM=1
> [...]
> -    clone_user_rev "$out" "$url" "$rev"
> +    if test -z "$rootDir"; then
> +        mkdir -p "$out"
> +        clone_user_rev "$out" "$url" "$rev"
> +    else
> +        clone_user_rev_to_tmpfile "$url" "$rev"
> +        mv "$tmpClone/$rootDir" "$out"
> +    fi

Nit: I'd prefer the if/else branches the other way around; I think code is generally easier to read when the positive case is first.
