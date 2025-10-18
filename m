From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/parse: only show first error
Date: Sat, 18 Oct 2025 17:26:04 +0000
Message-ID: <453214.rc2442515778@nixpkgs.nixlore.dev>
In-Reply-To: <453214.patch.a2def7f91422@nixpkgs.nixlore.dev>
References: <453214@nixpkgs.nixlore.dev> <453214.patch.a2def7f91422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453214#discussion_r2442515778
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/parse.nix b/ci/parse.nix
> @@ -20,24 +20,11 @@ runCommand "nix-parse-${nix.name}"
> [...]
>      export NIX_STORE_DIR=$TMPDIR/store
>      export NIX_STATE_DIR=$TMPDIR/state
> +    nix-store --init
>  
>      cd "${nixpkgs}"
>  
> -    # Passes all files to nix-instantiate at once.
> -    # Much faster, but will only show first error.

Should we retain some kinda explanation or justification comment?

In particular is it worth explicitly mentioning that this won't show all errors, but that this isn't important in CI? Or at least, not important enough to justify the cost.
