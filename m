From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-git: add --no-add-path argument
Date: Wed, 24 Sep 2025 00:10:45 +0000
Message-ID: <442337.rc2373725850@nixpkgs.nixlore.dev>
In-Reply-To: <442337.patch.7d75d07d4449@nixpkgs.nixlore.dev>
References: <442337@nixpkgs.nixlore.dev> <442337.patch.7d75d07d4449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442337#discussion_r2373725850
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/tests.nix b/pkgs/build-support/fetchgit/tests.nix
> @@ -105,4 +114,53 @@
> [...]
> +            ];
> +            outputHashMode = "recursive";
> +            outputHashAlgo = null;
> +            outputHash = hash;
> +            inherit url rev;
> +          }
> +          ''
> +            prefetch() { NIX_REMOTE='/tmp/store' nix-prefetch-git $@ "$url" --rev "$rev" | jq -r .path; }

```suggestion
            prefetch() { NIX_REMOTE=$(mktemp -d) nix-prefetch-git $@ "$url" --rev "$rev" | jq -r .path; }
```

Otherwise I don't think it would work outside the sandbox or on Darwin.

The code below should be adjusted as well.
