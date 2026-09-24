From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: enforce Automation/AI policy for commit attribution
Date: Thu, 24 Sep 2026 22:07:39 +0000
Message-ID: <566358.c5823033849@nixpkgs.nixlore.dev>
In-Reply-To: <566358@nixpkgs.nixlore.dev>
References: <566358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566358#issuecomment-5823033849
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd make sense to:

- introduce a `commit-linting-app`,
- convert the current commit lint CI failure into a blocking review,
- have this change be just another commit lint, surfaced in that review

?

The alternative would be to keep the existing commit linting as-is (CI failure), an introduce a `ai-policy-app` to post blocking reviews specifically about AI policy issues.

This may be easier to track if we decide to additionally introduce a two-step model,[^1] where we auto-close PRs that haven't resolved the AI-policy feedback after a few weeks/months, unless we also wanted to auto-close any stale PR that isn't addressing (or dismissing) commit linting feedback?

[^1]: Similar to the auto-close stale merge-conflict PRs idea
