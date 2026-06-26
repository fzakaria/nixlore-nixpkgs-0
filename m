From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Fri, 26 Jun 2026 11:00:09 +0000
Message-ID: <533376.c4808903768@nixpkgs.nixlore.dev>
In-Reply-To: <533376@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#issuecomment-4808903768
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> So long as total CI time (prepare → unlock) is in the same ballpark (minutes), I don't see `eval` being slower as a hard blocker.

Looks like CI's eval is actually what determins the overall CI run time.

If we assume[^1] your observed 20% increase in CPU time is representative and applies directly to eval _job_ runtime, it would add around 30s to the current ~3m job.

[^1]: big assumption, there's lots of moving parts

> > Slightly concerned that the "test" CI [didn't run](https://github.com/NixOS/nixpkgs/actions/runs/28050423325?pr=533376), as there are definitely CI changes that need testing here. Have you tested the CI changes in a fork?
> 
> It didn't run because I didn't touch any of the [paths it triggers for](https://github.com/NixOS/nixpkgs/blob/ab5c3e293d465a831fd80770603f80ec0065e931/.github/workflows/test.yml#L57-L91), so it's not needed because the interface used by CI didn't change at all, which is `nix-build ci -A eval.singleSystem`, which I did test ;)

Surprisingly, we actually use the _untrusted_ (PR branch's) CI implementation to orchestrate the eval: https://github.com/NixOS/nixpkgs/blob/a12b470eb8c4e9eee3e4c959e8c461f4f69b357a/.github/workflows/eval.yml#L206

So, that should mean that this PR's eval run is already using this PR's changes.

Looking at [this PR's latest run](https://github.com/NixOS/nixpkgs/actions/runs/28092018079?pr=533376), it's roughly the same overall job times as other recent PRs ([example run](https://github.com/NixOS/nixpkgs/actions/runs/28231670274?pr=535573)). Both those runs have 3m20s longest eval job, and 5m40s total workflow run; no observable difference.[^2]

---

I'm minded to merge this and see whether workflow/job time changes and how effectively it handles `meta.problems` in practice. Of course optimizations would be welcome, but they may be easier to review as dedicated PRs.

If we do observe significant slowdown, we can always revert. If we observe a small slowdown, I personally won't be too concerned.

[^2]: conflicting with the 20% CPU time increase you observed
