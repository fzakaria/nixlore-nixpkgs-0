From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Mon, 04 Aug 2025 16:35:01 +0000
Message-ID: <428076.c3151464867@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3151464867
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO it's important to be able evaluate nixpkgs with Nix 2.3, and ensure we come up with the same .drv hashes [1](#user-content-fn-1-a174498993da6d7562c8c15311ba60f8). This is to ensure we don't accidentially break hashing / eval semantics. Which unfortunately happened a few times, and got surfaced by impls like Tvix/Snix, on a large testbed such as nixpkgs.

If we want to use nixpkgs as a testbed for consistent hashing / eval semantics of newer Nix/Lix/Tvix/Snix/Whatever versions, then we **don't** need to continuously test all versions. It would be enough to compare 2.3 against all the versions of Nix and Lix we currently have in `pkgs` - and then continue comparing *these versions* against their updates in the future, i.e. an incremental approach.

We can do it like this:
- On each PR touching `ci/pinned.json` we run a matrix of Eval jobs for all Nix and Lix versions.
- We compare these outpaths between these versions to make sure they don't diverge.
- We also compare these outpaths to the latest push event on the target branch (master) to make sure they are still the same as in the earlier versions. (This is essentially what we already have with the rebuild labels - if a bump of pinned nixpkgs causes "rebuilds", we have a problem!)

> I don't use and don't think you should use Nix 2.3 on a "real" NixOS system, in daily-to-day use.

OK, I take this as a :+1: for removal in principle.

> So it having known vulnerabilities (as long as they're marked as such) is fine

The problem is that once these are marked insecure, this version will not be built by hydra anymore. This means it's not cached. And this means we can't use it in CI anymore. We can't rebuild it in GHA on-demand.
 
> So if we see Nix 2.3 simply as a "evaluation reference", discourage 2.3 usage on live systems by piping in a warn, and maybe build without AWS support to make the expression easier to maintain, what's the remaining language features that bumping minver would give us? Is it only path interpolation support?

"piping in a warn" doesn't work, because warnings are treated as failures for CI.

Bumping minver is not about "we want new language features", but about "we can't verify the minver claim anymore". If we claim to support 2.3, we should verify we do so. If we can't verify it, we shouldn't claim it. But with a lot of the discussion upthread, the whole concept of "min ver" doesn't really make sense anymore, especially considering that we have multiple implementations with *different* versions now - and considering the fact that Lix always reports the same version via the builtin.

> Would it be reasonable to drop nix 2.3 from `pkgs` and move the package into the `ci/` subtree? If the nix team are only wanting to maintain default and latest, then this probably makes sense.

This is probably much harder said than done. If we maintain it in `ci/`, we'd still need to build it, presumably on hydra. It would still need to land in the cache, so that we could use it. But as outlined above, I don't think we need it. If Nix 2.3 is not supposed to be *used*, then we should be able to just drop it and check eval incrementally.

> Can't we ratchet up the version we check with once we've verified it gives the same result as 2.3 for the paths we're testing?

I think with "ratchet up" you mean something like my suggestion above, correct?
