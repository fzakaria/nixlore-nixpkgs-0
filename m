From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI labelling and branch for PRs that rebuild all NixOS tests
Date: Thu, 04 Sep 2025 15:28:36 +0000
Message-ID: <437208.c3254242035@nixpkgs.nixlore.dev>
In-Reply-To: <437208@nixpkgs.nixlore.dev>
References: <437208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437208#issuecomment-3254242035
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther @emilazy after reading through the conversation, I'm not sure if there's consensus yet on the scope of the branch I'll tentatively call kernel-updates.

Personally, I agree with @emilazy here for the reasons outlined above.

My idea for a workflow would be essentially:

* create a kernel-updates branch from master, merge anything that has `10.rebuild-nixos-tests` and a "regular" rebuild-count that'd qualify for `master` into it (i.e. stuff that should go to staging because of 1000k+ rebuilds must not go into it)
  * this includes kernel updates
* when a kernel update is out, open a PR from kernel-updates to master. Everything on this branch should be considered "reviewed", i.e. it can be merged immediately once CI is green.

That way, we could utilize an implementation of #439634 for master vs kernel-updates (assuming there's a reasonable way to override if necessary).

I think this is preferable over merging kernel updates directly into master as we'd have a single merge-commit introducing the rebuilds vs. two. Also, it makes it harder to forget about merging this branch.

Open questions:

* "short-circuit" the workflow if the branch hasn't accumulated further changes? I know there's stuff like the test-driver or its Python dependencies, but I don't know how regular these things actually change.
* should we do the same 25.05? While I know of one case where this would've helped, I'm not sure if the frequency of these changes warrants the overhead.

Of course kernel-updates is a bad name, I just left it as placeholder. Other suggestions:

* `staging-nixos` as suggested by @emilazy : this is a pretty good summary of the scope. And given the somewhat special use-case, I'm not sure if we can boil the idea of the branch down into a name that's obvious for newcomers right away.
* `batch-with-kernel-changes` / `batch-with-kernel-and-tests` may be better at describing the what, but are a bit clunky and it's still not obvious why e.g. ruff should go in there.

Before I start implementing anything like this, wdyt @k900 @alyssais @fabianhjr ?
