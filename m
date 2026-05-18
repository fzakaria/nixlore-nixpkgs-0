From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/reviewers: keep team members when revoking stale requests
Date: Mon, 18 May 2026 18:47:33 +0000
Message-ID: <521625.c4480852856@nixpkgs.nixlore.dev>
In-Reply-To: <521625@nixpkgs.nixlore.dev>
References: <521625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521625#issuecomment-4480852856
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that seems to be the case. I think it works something like this for teams that have this GitHub feature enabled:

1. `nixpkgs-ci` review-requests a team (team is in `teams_to_reach` but not yet in `teams_reached`).
2. GitHub substitutes with a representative.
3. GitHub removes the team request.
4. Our bot sees that the team is in `teams_to_reach` and not yet in `teams_reached`. (Cron run)
5. `nixpkgs-ci` re-requests the team review.

But I'm not really sure why, after step 5, GitHub stops assigning representatives (according to nixpkgs' security review team's previously reviewed PRs).
