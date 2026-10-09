From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypdfium2: 5.13.0 -> 5.14.0
Date: Fri, 09 Oct 2026 11:42:52 +0000
Message-ID: <571912.rc4229717732@nixpkgs.nixlore.dev>
In-Reply-To: <571912.rc4225042761@nixpkgs.nixlore.dev>
References: <571912@nixpkgs.nixlore.dev> <571912.rc4225042761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571912#discussion_r4229717732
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

pypdfium2 and the ctypesgen fork follow a head-to-head development model. When we push changes to ctypesgen we want them to automatically extend to pypdfium2's main.
Just as if it were part of the pypdfium2 repository itself, except with its own tree and history.
https://github.com/pypdfium2-team/ctypesgen/issues/17 gives a more lengthy explanation.

So no, we definitely do not want to pin a commit that we'd have to keep updating manually. Therefore option 1 is out. Option 3 ("include ctypesgen sha in sdist") seems useless given that ctypesgen is already bundled in the sdist. Once you have the sdist, you have ctypesgen, so you wouldn't need to obtain it *again*.

That all said, I see the problem. I had indeed been thinking of a time-based resolution (pick the then head of ctypesgen at the time of release, [like the readme says](https://github.com/pypdfium2-team/pypdfium2/blob/7e6d6924356c1525df0c41b03d71c7e14fdbf4f6/README.md?plain=1#L79-L82)) but I agree that is not obvious to implement, and a better solution is needed.

Adding test files to the sdist would be a real option that I'd have to think about, but until now I tried to limit the sdist to the subset of files actually needed for installation.

What do you think about just leaving a record of the ctypesgen commit SHA on GitHub release level? Would that help?
