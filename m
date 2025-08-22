From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: pass outpaths via cachix instead of artifacts
Date: Fri, 22 Aug 2025 06:33:17 +0000
Message-ID: <435535.rc2292831803@nixpkgs.nixlore.dev>
In-Reply-To: <435535.rc2292149320@nixpkgs.nixlore.dev>
References: <435535@nixpkgs.nixlore.dev> <435535.rc2292149320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435535#discussion_r2292831803
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -106,98 +104,64 @@ jobs:
> [...]
> +      # will check cachix again for whether Eval has finished. If no Eval result from the
> +      # target branch can be found the second time, we proceed to run it in here. Attrpaths
> +      # generation takes roughly 30 seconds, so for every normal use-case this should be more
> +      # than enough of a head start for Eval on the target branch to finish.
> +      # This edge-case, that Eval on the target branch is delayed is unlikely to happen anyway:
> +      # For a commit to become the target commit of a PR, it must *already* be on the branch.
> +      # Normally, CI should always start running on that push event *before* it starts running
> +      # on the PR.

> Presumably merge queues will also help to eliminate this, because commits will have been evaluated _before_ being merged into the target branch. Therefore any commit that can be a base commit must already have a cached eval?

Correct!

> I guess maybe the final merge commit itself may not have an eval associated with it; I'm not sure if the "merge group" in the queue contains the _actual_ merge commit, or just the commits to be merged?

According to my tests, he commit in the merge queue will be the commit to appear on the target branch, there will be no additional merge.
