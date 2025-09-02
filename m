From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: block PRs targeting master which have too many rebuilds
Date: Tue, 02 Sep 2025 19:05:45 +0000
Message-ID: <439634.c3246477018@nixpkgs.nixlore.dev>
In-Reply-To: <439634@nixpkgs.nixlore.dev>
References: <439634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439634#issuecomment-3246477018
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And that includes full `stdenv` rebuilds? These could theoretically go to master as well?

We did this recently for a Perl security fix. In retrospect, it did not go well, and was a regrettable decision. But that is a question of “what can Hydra handle right now and what should we prioritize between competing priorities?”, which I think is qualitatively different from something like “breaking the eval on `master`”, which should never happen. Being able to make such judgement calls (in consultation with others where relevant), and recognize when they’re qualified or not to do so, is a large part of the job of a committer, IMO. “`master` should always evaluate” is a property we want to hold constant, but where to spend Hydra resources is a fuzzy thing.

I suppose one way I would put it is that we cannot reasonably defend against an actively malicious committer at present, so CI provides good safeguards and improves our workflow, but outright forbidding things that there could ever be a reason to do isn’t great. (Not that it wouldn’t be nice to not have to fully trust committers, but in terms of the scale of damage a committer can do, “waste Hydra resources” is not something I think we could ever adequately defend against. After all, nothing stops you from merging 1,000 single‐rebuild PRs.)

> In any case, these will block the auto-merge.

I am wondering how this will work with merge queues – you can have a PR that is low‐rebuilds, queue it up, and then `staging-next` lands with a change that makes the package you touched a mass rebuild, and now in the queue it’s a mass rebuild suddenly. I guess it should be booted out of the queue and have CI run again to update the labels/add the blocking review in that case, so that the judgement can be made explicitly?

Another awkward situation is related to this: merging a small update on `master` that causes a mass rebuild *during* `staging-next`. This has happened a couple of times in the past few months. I am not sure if it is worth trying to prevent in CI or not.

> Just to confirm: Does that still hold when we consider all kernel updates to go through the special `kernel-updates-and-nixos-test-driver` branch, and thus be automatically exempt and not trigger a warning anyway? Aka taking kernel updates out, is that still frequent enough?
> 
> We also have different warning levels in those dismissable reviews: important, warning, error. We could map these to different numbers, if wanted. 500-1000 doesn't need to look the same as 5k+.

I will defer to @vcunat here, but my feeling is that many of the non‐kernel PRs in https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+label%3A%2210.rebuild-linux%3A+501-1000%22+is%3Amerged+base%3Amaster+-base%3Astaging+-base%3Astaging-next were fine to merge; e.g. ImageMagick at 523 Linux builds and 404 Darwin builds doesn’t look so bad, and 512 rebuilds for a WebKit security update seems much better than waiting a couple weeks for `staging`.

The red label *is* the warning, right? If auto merge or merge queues are making those ineffective then we should solve that, because we communicate a lot of things through labels. Personally, I don’t think hitting the merge button before seeing the rebuild count is a good idea, but if possible, maybe we need some logic to reject merges when the visible rebuild count increases from when auto‐merge was enabled. That might also handle the queue situation for free.
