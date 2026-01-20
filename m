From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] {workflows/eval,ci/github-script}: check for mass and NixOS test rebuilds targeting master/release-* branches
Date: Tue, 20 Jan 2026 11:07:16 +0000
Message-ID: <481734.c3772321033@nixpkgs.nixlore.dev>
In-Reply-To: <481734@nixpkgs.nixlore.dev>
References: <481734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481734#issuecomment-3772321033
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> somehow pull_request_target is running the workflow files from either the head branch or master, not the base branch.

I've not looked closely enough to see if it's relevant in this case, but some jobs checkout CI files from the untrusted PR merge commit. Therefore, even if the target branch's trusted workflow files are used by `pull_request_target`, this doesn't mean _all_ CI files will come from the target branch.

> I suggest bypassing the queue on this PR.

Sometimes this is expected and necessary when merging CI changes.
