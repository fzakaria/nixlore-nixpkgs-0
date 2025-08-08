From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: Add rootDir argument
Date: Fri, 08 Aug 2025 14:13:00 +0000
Message-ID: <427165.rc2263110321@nixpkgs.nixlore.dev>
In-Reply-To: <427165.rc2260368848@nixpkgs.nixlore.dev>
References: <427165@nixpkgs.nixlore.dev> <427165.rc2260368848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427165#discussion_r2263110321
X-GitHub-Login: YorikSar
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

In general I think smaller branches should go first to drop them from the context of the reader, and those smaller branches are usually produced by negative checks. In this case though, branches are pretty much equally small, and the whole if block is easily comprehensible.
But I don't have a strong opinion in this case, so I'll do as you wish.
