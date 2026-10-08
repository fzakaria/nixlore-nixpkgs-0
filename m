From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypdfium2: 5.13.0 -> 5.14.0
Date: Thu, 08 Oct 2026 23:07:32 +0000
Message-ID: <571912.rc4225042761@nixpkgs.nixlore.dev>
In-Reply-To: <571912.patch.6c1afaf3b102@nixpkgs.nixlore.dev>
References: <571912@nixpkgs.nixlore.dev> <571912.patch.6c1afaf3b102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571912#discussion_r4225042761
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/update.sh b/pkgs/development/python-modules/pypdfium2/update.sh
> @@ -0,0 +1,50 @@
> [...]
> +
> +version=$(nix eval --raw --file . "$UPDATE_NIX_ATTR_PATH.version")
> +release_date=$(
> +  curl -fsSL "https://api.github.com/repos/pypdfium2-team/pypdfium2/commits/$version" |
> +    jq -er '.commit.committer.date'
> +)
> +
> +# The fork has no release tags. Select its head at the time of the release,

@mara004 The latest pypdfium2 version is a bit painful for nixpkgs. We need to fetch ctypegen but we don't exactly know which sha was used to produce sdist. We would use sdist, but it lacks test files, and we want to run the suite before version bump.

Anything of the list would be an improvement:
- ctypegen being a proper git submodule pinned to a commit;
- test files added to sdist;
- at least - include ctypegen sha in sdist.

I'd prefer test files in sdist, then git submodule, then sha file in sdist, in this order.

WDYT?
