From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pypdfium2: 5.13.0 -> 5.14.0
Date: Fri, 09 Oct 2026 11:55:39 +0000
Message-ID: <571912.rc4229823380@nixpkgs.nixlore.dev>
In-Reply-To: <571912.rc4225042761@nixpkgs.nixlore.dev>
References: <571912@nixpkgs.nixlore.dev> <571912.rc4225042761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571912#discussion_r4229823380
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

Or perhaps better than an individual release file, add the ctypesgen SHA as a new field to `autorelease/record.json` as suggested back in https://github.com/pypdfium2-team/ctypesgen/issues/17#issuecomment-2386507630

But yeah, including tests in the sdist might be desirable as well.
