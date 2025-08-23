From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.05] rundeck-cli: replace `jdk` with `jre11_minimal_headless`
Date: Sat, 23 Aug 2025 22:08:27 +0000
Message-ID: <436204.c3217441245@nixpkgs.nixlore.dev>
In-Reply-To: <436204@nixpkgs.nixlore.dev>
References: <436204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436204#issuecomment-3217441245
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Difference between [95dd1eb](https://github.com/NixOS/nixpkgs/commit/95dd1eb82d637bfc357120f4b5244e87f4c4ef03) and original [7c0d6e3](https://github.com/NixOS/nixpkgs/commit/7c0d6e3759bdbcd7bc6c1370604b28a8497d5960) may warrant inspection.

There's a `rundeck-cli: 2.0.8 -> 2.0.9` in #422077, which is being backported here. However there's another `rundeck-cli: 2.0.8 -> 2.0.9` from #422040 that is already backported.

The diff in both PRs shows the version and hash being bumped. Looking at the merge dates they were both merged within a day of each other, so I guess they were developed in parallel and git resolved the conflict automatically when merging.

In this case, when cherry-picking 95dd1eb we only apply the changes that aren't already present from 3d3647c56b74b8d9c057ddd47335caa0072b1291. I'll reword the commit to `rundeck-cli: makeWrapper → makeBinaryWrapper` and call it a "partial" cherry-pick.
