From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Fri, 08 Aug 2025 19:49:06 +0000
Message-ID: <428076.c3169123918@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3169123918
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the goal to check nix implementations eval our tests correctly, or to check that nixpkgs itself is compatible with the minimum-supported version? (Or both)?

The idea is to do both, kind of. Since we don't have the resources to test all of nixpkgs against all these versions all the time, we can only run additional checks at a lower frequency.

In this approach, this frequency is dictated by how often `ci/pinned.json` is updated. Whenever that happens, all of nixpkgs is tested against all the versions we have in the new pin.

This tests both:
- Nixpkgs should not have any eval failures at this time. If it does, we can fix them. The "compatible with all supported versions" check has a delay, yes, but that's a practical consequence of not having infinite resources.
- Nixpkgs should evaluate the *same* with all these versions. If we run all these versions, we can just as well compare the results against the target (master) branch - the ratchet check for eval consistency is there with minimal additional effort.

The timing (update of `ci/pinned.json`) is chosen, because it's the only meaningful time to do it: This is the time where potentially new versions are introduced to CI. It makes little sense to keep testing against the same pinned instance over and over again, for example on a schedule.
 
> Having a check for eval consistency between nix versions/implementations sounds useful, but my understanding was the reason we kept the minimun-version test around was to ensure nixpkgs doesn't inadvertently start using newer syntax or language features.

The discussion in this PR has, for me, resulted in the understanding that "minimum version" is not a useful concept to have anymore, with different implementations starting to diverge. The ratchet style check just tests *all supported versions*, where "support" is defined by "is available in the pin". I think that definition is reasonable and practically useful.

> So even with this new "ratchet" test, I still think we need to find a way to package and cache the minimum supported version, ideally outside of the `pkgs` tree.

Well, no, not really. The "minimum" you're referring to would be 2.18 after this PR. But 2.18 shouldn't be thought of a "minimum version" anymore, imho. "Exposing a version of *at least* 2.18" is **one feature** that each supported implementation needs to "support". We can extend this to other feature checks later. But we can't "raise" this version, because Lix is just not going to report anything higher, ever.

This does *not* mean, that Nix 2.18 is factually still supported after this PR. It would not be, because it's not available in Nixpkgs anymore.
