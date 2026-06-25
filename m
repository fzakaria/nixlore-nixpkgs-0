From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Thu, 25 Jun 2026 16:43:33 +0000
Message-ID: <532943.c4802029523@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4802029523
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's there if you can't build the package due to a structural issue.

Is `meta.broken` not also relevant when (important) runtime features are known to be broken? I wasn't aware it was exclusive to build-time issues.

> broken is inappropriate for a package where a test breaks on an optional feature

Agreed, but tests exist to _test_ the program. When they fail we need to ask the question "is something in the program actually broken". And if so, is it something important.

This is why I keep asking\* whether the error these tests are running into something that end-users could also run into when using the program, or if the problematic code is only part of the test harness and not exposed to the actual program.

_\*I'm not trying to block or be awkward; I'm just trying to get a clear understanding of the issue._

---

While no one has answered that, I can infer from the way you phrased "optional feature" that runtime usage _could_ indeed run into the issue, but that it doesn't affect a critical part of the program that'd justify flagging `meta.broken` or another warning.

---

> We don't really have a "deprecated" status. We'll drop the package once there's a suitable replacement.

We have `meta.knownVulnerabilities` which can be relevant if the lack of maintenance is considered a security issue. We also have `meta.problems` for (e.g.) when a package is "marked for removal", but it can't be used yet due to CI issues.
