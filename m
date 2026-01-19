From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] {workflows/eval,ci/github-script}: check for mass and NixOS test rebuilds targeting master/release-* branches
Date: Mon, 19 Jan 2026 21:04:55 +0000
Message-ID: <481734.c3770116207@nixpkgs.nixlore.dev>
In-Reply-To: <481734@nixpkgs.nixlore.dev>
References: <481734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481734#issuecomment-3770116207
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron Looks like (1) rerunning didn't fix, and (2) other PRs against `release-25.11` are failing with the same problem (#481754, #481755).

I suggest bypassing the queue on this PR. I have no clue why `pull_request_target.yml` would use the eval workflow from `master`: [GitHub documents that](https://docs.github.com/en/actions/how-tos/reuse-automations/reuse-workflows#calling-a-reusable-workflow), for the syntax used in [.github/workflows/pull-request-target.yml:L81](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/pull-request-target.yml#L81), the "called workflow is from the same commit as the caller workflow", and the caller workflow should be on `release-25.11`'s tip (that's the whole point of `pull_request_target`!).
