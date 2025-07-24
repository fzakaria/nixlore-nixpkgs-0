From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval: fail on asserts when generating attrpaths
Date: Thu, 24 Jul 2025 14:13:34 +0000
Message-ID: <426629.c3113638698@nixpkgs.nixlore.dev>
In-Reply-To: <426629@nixpkgs.nixlore.dev>
References: <426629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3113638698
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not merging because of a regression in [#427219 (comment)](https://github.com/NixOS/nixpkgs/pull/427219#issuecomment-3113024199).
> 
> Is this resolved now with #428023 merged?

Correct.

> > Will wait for the channel to be unblocked in case there are any other eval errors hiding that require a revert of the linux commit.
> 
> Is there an unrelated channel blocker that's preventing us from knowing if this PR is good now?

I don't know of any other channel blocker, no. But it could be that hydra spits out another Eval error, at least in theory. That's because the one above was not noticed because of https://github.com/NixOS/nixpkgs/pull/426629#issuecomment-3109232541 - aka the outpath-step silently catching those errors.

TLDR:
- Before this PR, all asserts were silently caught.
- After this PR, we catch some asserts, but not all.
- Leading up to this PR we caused one known regression, where a new eval error appeared because of us removing an assert.

This PR in itself is not a problem and could be merged. It's just the case of: What if we get another eval error from one of the earlier changes, that we can't easily fix - and thus we want to revert, for example, the "remove the assert in the linux kernel" commit? Once we revert that, we must revert this, too.

Thus, I'd rather wait a bit here to make sure that all the previous changes made it through hydra once.
