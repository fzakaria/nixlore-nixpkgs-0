From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Thu, 24 Jul 2025 16:25:35 +0000
Message-ID: <428076.c3114096250@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3114096250
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it’s good to ensure all of (minimum versions, default versions, latest versions) work. That would be too much, though, so we have to pick and choose.

If we just compare minimum vs latest, then:
- If we check only latest in Nixpkgs, we risk using features that older versions don't understand.
- If we check only minimum in Nixpkgs, we can still rely on both Nix and Lix having a strong incentive to be able to evaluate older code.

I'd say the chance for breakage is smaller in the second case, although https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3113984770 explicitly mentions removal of "integer overflow". So we'd need to make sure to at least test with a version that throw for this as well.

> I don’t have a strong opinion on what we should pick if we can only have one except that it seems best to be conservative about unnecessary changes in this PR since it’s already likely to be a matter of some controversy.

Absolutely, I don't intend to make any changes that way in this PR. But it's important to understand which direction to take wrt to `nixVersions.minimum`.

My current gut feel is going towards: We should define both a minimum Nix and a minimum Lix version and test against both of these. But only these, not stable or latest - that would use too many resources.

Also, since Lix is removing support for a few things, I would run Lix in PRs, to catch somebody using the removed features early. Then run Nix on pushes and then compare the results. This should give us really good coverage already.

Since new versions are only introduced when updating the pinned nixpkgs, we could also add a matrix of eval jobs *only when `ci/pinned.json` changes* - and then test eval for all nix/lix versions at once, comparing hashes between them for consistency.
