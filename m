From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 07:29:14 +0000
Message-ID: <480141.rc2693272073@nixpkgs.nixlore.dev>
In-Reply-To: <480141.rc2692229954@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev> <480141.rc2692229954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#discussion_r2693272073
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/pinned.json b/ci/pinned.json
> @@ -9,9 +9,9 @@
>        },
>        "branch": "nixpkgs-unstable",
>        "submodules": false,
> -      "revision": "ee09932cedcef15aaf476f9343d1dea2cb77e261",
> -      "url": "https://github.com/NixOS/nixpkgs/archive/ee09932cedcef15aaf476f9343d1dea2cb77e261.tar.gz",
> -      "hash": "1xz5pa6la2fyj5b1cfigmg3nmml11fyf9ah0rnr4zfgmnwimn2gn"
> +      "revision": "61db79b0c6b838d9894923920b612048e1201926",

Yeah, the nix-version-matrix check relies on not changing any other files while bumping ci/pinned. Otherwise the performance metrics don't make sense. Same goes for rebuilds - it confirms that there are no different outpaths between different interpreter versions and thus relies on not changing any other files in the same PR.

So the idea would be to delay as many changes as possible to later, i.e. temporarily disable new nixd checks and such.

It *could* be that some outpath change is triggered by a new nixfmt changing a file that is included via something like `src = ./.` or so, in which I case it might make sense to first try which of the changes are already possible to apply *before* the update (could be some that nixfmt already *allowed* before, but didn't enforce, which might solve the problem) in a separate PR.

If none of that helps, I'd first push only the update to the PR, confirm the CI results to have the version matrix check pass, then push the formatting changes and ultimately merge despite the failing CI. Aka confirm both CI jobs in separate pushes. You can only bypass the version matrix eval check this way, because it won't be checked on the target branch again. Obviously, you can *not* bypass the treefmt check that way.

Hope that helps :)
