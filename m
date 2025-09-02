From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: block PRs targeting master which have too many rebuilds
Date: Tue, 02 Sep 2025 17:52:33 +0000
Message-ID: <439634.c3246280203@nixpkgs.nixlore.dev>
In-Reply-To: <439634@nixpkgs.nixlore.dev>
References: <439634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439634#issuecomment-3246280203
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something already on my agenda. It will need few changes to the structure of the related jobs, because the part that is posting the review comment is currently done way before Eval finishes.

> We’d need a permanent override for special cases; we’ve merged large security builds to `master` before.

And that includes full `stdenv` rebuilds? These could theoretically go to master as well?

We *could* also stage things in a way, where a `stdenv` rebuild is actually blocking, but a `5k+` rebuild (the highest label we have) is still only a dismissable review comment. Just asking, that's for you to judge.

In any case, these will block the auto-merge.

> Even with an override, I think the gate should be at the 1000 mark, not 500. I don’t think the judgement call involved warrants a blocking comment before that point.

Just to confirm: Does that still hold when we consider all kernel updates to go through the special `kernel-updates-and-nixos-test-driver` branch, and thus be automatically exempt and not trigger a warning anyway? Aka taking kernel updates out, is that still frequent enough?

We also have different warning levels in those dismissable reviews: important, warning, error. We could map these to different numbers, if wanted. 500-1000 doesn't need to look the same as 5k+.
