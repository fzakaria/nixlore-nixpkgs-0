From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/lint: fully skip the `commits` job in Merge Queues
Date: Thu, 18 Dec 2025 13:36:01 +0000
Message-ID: <472018.c3670329688@nixpkgs.nixlore.dev>
In-Reply-To: <472018@nixpkgs.nixlore.dev>
References: <472018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472018#issuecomment-3670329688
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the `Test` workflow runs the `Lint / commits` job against this PR, then everything is working correctly.

Seems to be working.

A quirk of the `Test` workflow is that it runs in both `Test / PR` _and_ `Test / Merge Group`, because in reality `Test` is run on `pull_request` so `github.event.pull_request` is present even when running `merge-group.yml`.

I don't think this is an issue, but if we want `Test` to more closely simulate production, we could pass around a `workflow_call` `input`. I suspect this would get messy, though.
