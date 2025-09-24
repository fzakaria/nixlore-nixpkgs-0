From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-git: add --no-add-path argument
Date: Wed, 24 Sep 2025 00:10:08 +0000
Message-ID: <442337.rc2373725079@nixpkgs.nixlore.dev>
In-Reply-To: <442337.patch.f12f3dfb2111@nixpkgs.nixlore.dev>
References: <442337@nixpkgs.nixlore.dev> <442337.patch.f12f3dfb2111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442337#discussion_r2373725079
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -494,36 +496,33 @@ else
> [...]
> -        hash=$expHash
> -    fi
> -
> -    # If we don't know the hash or a path with that hash doesn't exist,
> -    # download the file and add it to the store.
> -    if test -z "$finalPath"; then
> -        clone_user_rev_to_tmpfile "$url" "$rev"
> +    clone_user_rev_to_tmpfile "$url" "$rev"

The new code seems to unconditionally fetch, even if the store path with the expected hash is already there, this is a regression.

I pushed a commit to gift you a regression test for this :P

Run with
```bash
nix-build -E 'with import ./. {}; fetchgit.tests.cached-prefetch-avoids-fetch'
```
