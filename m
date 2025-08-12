From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 16:05:36 +0000
Message-ID: <433057.c3180044976@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3180044976
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I agree with “not testing things not available in Nixpkgs”, at least; I don’t know if it makes sense to spend a ton of eval resources on checking a bunch of separate Lix versions for every PR in the merge queue, for instance – and anything we don’t do in the merge queue is a second tier of support already.

To be clear: I would **not** want the current "matrix of versions" that we test in updates to `ci/pinned` to happen in the merge queue. That's far too much in terms of resources. So "testing *all* versions" would always be "second tier" in that regard, because the checks for it are delayed until the next pinned update. We could, however, either run both Nix *and* Lix in the merge queue or run one of these in the merge queue and the other in PRs (where we still need Eval for labeling anyway). The former would still double the required resources, so I prefer the latter. Making both of these required and comparing the results (we already do) should give us the same kind of "test two branches, assume the fork point is likely good as well" verification for Nix 2.18. I think this would be a very good result already and a big improvement over what had been the status quo until recently.
