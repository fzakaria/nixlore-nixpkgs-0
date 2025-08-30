From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI: Automatically notify/request review of maintainers for dependents affected by the addition of knownVulnerabilities
Date: Sat, 30 Aug 2025 12:01:36 +0000
Message-ID: <438368.c3239218036@nixpkgs.nixlore.dev>
In-Reply-To: <438368@nixpkgs.nixlore.dev>
References: <438368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438368#issuecomment-3239218036
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For instance, the average package maintainer probably doesn’t care about some issue in a library two levels up causing it to be broken only on one platform in a way that’s expected to be fixed? It’s at least not obviously actionable for them.

I suspect they may care about dependencies of their package being broken, dropped or insecure... Even if there is nothing they can do about it, besides voice their concerns or objections on the PR causing the regression.

If the failure is channel blocking, they can be re-assured that a solution will come quickly. If the failure is _not_ channel blocking, I can see how the average leaf-package maintainer would be rightfully concerned about their package breaking due to dependency issues.

The increased attention may also help to highlight premature `drop` PRs that should not be merged.

In some cases, this may give maintainers early warning to drop optional dependencies from their package inputs, or switch to alternative implementations of a dependency.

In the best case, this will make leaf-package maintainers more aware of issues in their dependencies; regardless of whether they can do anything about them. In the worst case, this could increase controversy, friction, and noise on legitimate `drop` and `mark insecure` PRs.

My instinct is that this kinda increased transparency is a good thing; at least once everyone gets used to it. But I guess we'll see how it plays out in practice, if and when it is implemented.
