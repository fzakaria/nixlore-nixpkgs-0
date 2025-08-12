From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 16:58:25 +0000
Message-ID: <433057.c3180220683@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3180220683
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t think we can compare results between something done on a PR and something done on a later queue entry, as they will have different bases?

The idea would be to:
- Run Lix in the Merge Queue.
- Run Nix in the PR.
- Don't run anything on `push` anymore.

The PR run compares against "the target branch". The commit the "test merge commit" merges into is the last commit on the target branch. The Eval run we use for comparison is the Eval run *from the Merge Queue* - but ofc, not from *this* PR, but from whatever was last merged into the target branch.

This results in the same kind of comparison we currently have, but with two versions compared against each other. And both of these are requirements *before* actually merging.

Edit: The "Nix and Lix differ in Eval" problem would not be a hard fail here, it would be a "soft" fail: This difference would start showing up in every PR as a rebuild. But that's not the thing we are primarily guarding against. The hard check is the fact that any change must Eval at all on both versions, not that it's exactly the same result.
