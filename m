From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider replacing ofborg with builds in GitHub Actions?
Date: Sat, 04 Apr 2026 20:49:41 +0000
Message-ID: <506749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/506749
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently have a situation where:

1. The ofborg queue is famously overloaded for Darwin to the point of being widely ignored, and IIRC we’ve had recent situations where the Linux capacity was unavailable too.
2. [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review) checks more thoroughly than ofborg by building reverse dependencies, doesn’t rely on commit message parsing, integrates with the GitHub Actions eval, and is very commonly used, listed in our pull request checklist, and often run in GitHub Actions in a fully automated manner using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha).

Previously, we were limited by how much we could use GitHub Actions compute by the [concurrency limits](https://docs.github.com/en/actions/reference/limits#job-concurrency-limits-for-github-hosted-runners); running actual builds in GitHub Actions was not an option, at least without using hacks like running builds inside user forks, which seemed like the kind of thing GitHub might not be happy about.

However, now that our sponsored plan has been upgraded from Teams to Enterprise, these limits are much higher: 500 simultaneous jobs for Linux, and 50 for macOS (admittedly much lower, but still likely more capacity than ofborg currently manages for Darwin). This large increase in limits was something GitHub highlighted on call with us around the upgrade, and in fact they specifically pointed out that if we run into the higher limits we can get in touch with them to see about getting them raised – I suppose Azure is not short on capacity :)

Therefore, I think it makes sense to consider taking advantage of this by running package builds for PRs inside our usual GitHub Actions CI. The runners are slow, but the only limitation beyond concurrency is the 6 hour limit for job runtime.

To save on reimplementation work and enjoy its other advantages, we could use `nixpkgs-review` for this. We obviously can’t do a complete `nixpkgs-review` run on every PR – for changes to `stdenv`, that would be every package. There’s also some packages that probably can’t be successfully built before the timeout at all – I wouldn’t be too surprised if a Chromium or LibreOffice build manages to hit that limit on the runners. However, most PRs cause a small number of rebuilds; for the majority of PRs, running `nixpkgs-review` in CI would give results equally good or better than ofborg, and eliminate a common source of manual review toil.

We can also limit the total number of rebuilds, to avoid wasting concurrency slots on world‐rebuild PRs. The simplest option would be to skip the job on PRs with sufficiently many rebuilds, but I think we can do better. The ideal would probably involve [limiting the depth](https://github.com/Mic92/nixpkgs-review/issues/554), as I sketched out some time ago, but a simple option that shouldn’t require changes to `nixpkgs-review` would be to just limit the number of builds on the fly; e.g. cancel the review once Nix logs more than *n* builds having been started. Ideally, we’d pick *n* such that a world rebuild can at least build up to `stdenv` – something ofborg is capable of doing on Linux and used to be capable of doing on Darwin. (I’m sure @alyssais would appreciate not having to ping me to test Meson updates on macOS!)

Since ofborg is currently purely advisory and never blocks merge, it’d be fine to only give the green check mark if a full `nixpkgs-review` can complete, and present timeouts or limited rebuilds the same way as failures, as grey‐square cancelled jobs. In future we could potentially do better – say, signalling a failure with an explicit red cross if any builds at the first depth fail. (AIUI, the checks API used by ofborg doesn’t make this possible to do at all, and although I’ve seen blocking on ofborg come up multiple times, it doesn’t seem like it’d be viable with its current level of reliability.)

The machines currently used for ofborg could be repurposed to help with uses that we can’t fulfil with GitHub Actions, like community builders or potentially even Hydra. It’d also eliminate the need to maintain the ofborg codebase and infrastructure, which AIUI has been a bottleneck in recent years (major props to Helsinki Systems for keeping it going after the end of the Equinix Metal sponsorship!).

The main uncertainty I have here is around caching: I believe ofborg caches built store objects across builds, which could make a difference for PRs to `master` between Hydra evals, and PRs to `staging` that don’t rebuild the world. I believe our CI already has a Cachix cache, but I don’t know if it would work for this purpose, or how much of a difference it’d make either way. We’d also need to ensure that CI evaluating insecure/unfree packages doesn’t lead to trying to build them (or failing because we can’t), but I suppose `nixpkgs-review` might already handle that?

Of course, a downside is that this ties our CI more to GitHub. I think, though, that we are already quite locked in there as far as CI code goes – indeed, even the ofborg codebase itself is coupled to GitHub – so we’re currently essentially leaving free compute on the table without getting meaningful decoupling out of it. Even if we were to move back to self‐hosted runners or a different CI system, the `nixpkgs-review` integration would still be valuable, and it seems unlikely to me that it’d meaningfully increase the migration work over what the ofborg codebase would already require.

cc @NixOS/nixpkgs-ci @dasJ @Conni2461

---
GitHub: https://github.com/NixOS/nixpkgs/issues/506749
