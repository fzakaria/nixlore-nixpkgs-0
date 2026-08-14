From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Fri, 14 Aug 2026 10:29:15 +0000
Message-ID: <550500.c5292282124@nixpkgs.nixlore.dev>
In-Reply-To: <550500@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#issuecomment-5292282124
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This means that every PR with a base before this was merged needs rebasing when pushed to again, I guess? That’s quite a long tail; I think a fallback would be warranted even now.

I agree a fallback would be useful, but this shouldn't affect PRs with an old base; only PRs whose base branch does not have this change _at all_.

The "trusted" code is checked out from the _latest HEAD_ of the base branch ref, not the actual base commit SHA. Usually that means "latest `master`" or "latest `staging`", for example.

> Although I rebased https://github.com/NixOS/nixpkgs/pull/549373 and it’s still failing. Some new issue with stacked PRs?

That PR shows `wip-emily/push-nvpsyzzvkvyq` as its base branch, so we don't get the usual benefits of "latest base branch HEAD".
