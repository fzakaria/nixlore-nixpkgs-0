From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 17:34:50 +0000
Message-ID: <435294.rc2288858240@nixpkgs.nixlore.dev>
In-Reply-To: <435294.rc2288550640@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.rc2288550640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288858240
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners-v2.yml b/.github/workflows/codeowners-v2.yml
> @@ -64,9 +64,11 @@ jobs:
> [...]
> -          # This cache is for the nixpkgs repo checks and should not be trusted or used elsewhere.
> -          name: nixpkgs-ci
> -          authToken: '${{ secrets.CACHIX_AUTH_TOKEN }}'
> +          # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs CI.
> +          name: ${{ vars.CACHIX_NAME || 'nixpkgs-ci' }}
> +          extraPullNames: nixpkgs-ci
> +          authToken: ${{ secrets.CACHIX_AUTH_TOKEN }}
> +          pushFilter: -source$

> I also have a mild preference for the scheme used in the so-called "Magic Nix Cache" where the GitHub actions cache is used.

Thought about this a little bit.. the downside of anything based on GHA cache is, that these caches are always branch specific with the exception of the default branch. The default branch's cache is available everywhere. But that means we actually need to run all these things that we currently run only in PRs also on push events.

We will want to run these things on the merge queue, but once we do we certainly don't want to double the resources to run them on push as well. So I think that kind of cache is not going to work well for us, especially considering that stable branches will not be considered "default" in the sense of that anyway.
