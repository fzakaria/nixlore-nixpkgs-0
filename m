From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypdfium2: 5.13.0 -> 5.14.0
Date: Fri, 09 Oct 2026 14:08:11 +0000
Message-ID: <571912.rc4231001851@nixpkgs.nixlore.dev>
In-Reply-To: <571912.rc4225042761@nixpkgs.nixlore.dev>
References: <571912@nixpkgs.nixlore.dev> <571912.rc4225042761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571912#discussion_r4231001851
X-GitHub-Login: mara004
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

Yeah, I opted for including the hash so people aren't forced to use the sdist as input.
Like this you could also clone the repository, check out a release commit, json query the ctypesgen sha, and clone it at that revision.
