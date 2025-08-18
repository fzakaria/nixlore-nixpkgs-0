From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] at-spi2-core: fix systemdLibs dependency
Date: Mon, 18 Aug 2025 10:35:33 +0000
Message-ID: <433749.c3196110375@nixpkgs.nixlore.dev>
In-Reply-To: <433749@nixpkgs.nixlore.dev>
References: <433749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433749#issuecomment-3196110375
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Well, the pull_request target part should just not play any role in "required status checks".
>
> There are probably exceptions to that?

Sorry, a "target" accidentally sneaked in there - please ignore that. The `pull_request` triggered workflows should *not* block a PR. We use them to test new workflows, when we work on CI. Of course the feedback of those is important. But since they interact with other parts of CI, they can't be guaranteed to always pass, even if the changes are good. That's the case, for example, when the interface between push events on the target branch and pull_request_target events in the PR changes - then the pull_request event will already use the new interface, but there was no related push, yet.

> > And it should just not be run at all.
>
> You mean that branch switching should be done differently?

I mean that CI should not run on that intermediate state that often happens when switching master -> staging or the other way around, where the branch temporarily contains a lot of commits from the other branch. These other commits often also contain changes to the workflows, which had already been merged earlier. Right now, these trigger the `pull_request` stuff - but they don't need to. They had already been tested.

You might know the comments that the codeowners job posts from time to time: "This PR includes xyz commits from another branch, you probably want to rebase". This check prevents the codeowners job from doing those nasty mass pings in this scenario. But that's the only thing that is guarded by this check right now - and I am just saying, that we need to guard all other jobs on the same as well. This is a temporary state, that needs to be fixed first, before it makes sense to run CI again.

> > When a job times out with the timelimit we set for each job, it will appear as cancelled. <…> This was barely visible at all, so the current "red" reporting is much better, because these cases need to be hard fails.
>
> Wait what? Timeouts on staging need to be hard fails? When?

This has nothing to do with staging. For example, the "check cherry picks" job currently has a timeout of 3 minutes. But it was implemented very inefficiently, so it timed out - it would have needed an hour or more for some backports with many commits. This timeout would silently be "OK to merge" in terms of required status checks. This is actually dangerous, because it means some backports would not have been checked properly anymore, assuming the check cherry pick job did its work. Now, these timeouts cause hard fails.

GitHub Actions CI is designed that it should never timeout on staging. We're building the manual, the shell etc. (all the "Build / ...") based on the pinned nixpkgs revision in `ci/pinned.json`, which is always cached. Of course, OfBorg can timeout on staging, but that's not included in the required status checks anyway and entirely separate.

There are no exceptions to be made (wrt to GHA CI) for staging or so. The only exceptions that should be made *right now* is after a switch from master to staging (or similar from release branch to master etc.), where this specific case that I detailed here can happen. I hope to solve this soon, though, so "merging with red checks" should **not** become a habit / something to regularly do.

I hope that clarifies it a bit more?
