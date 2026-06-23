From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Tue, 23 Jun 2026 17:05:39 +0000
Message-ID: <534652.rc3461538572@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r3461538572
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.js b/ci/github-script/stale-conflict.js
> @@ -0,0 +1,143 @@
> [...]
> +      'To get it moving again:',
> +      '',
> +      '- Rebase it against the target branch and resolve the merge conflict.',
> +      '- If the PR is ready but nobody has reviewed it, [request a review](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/requesting-a-pull-request-review) from people who previously reviewed or merged related changes. [`git blame`](https://git-scm.com/docs/git-blame) and the file history are good ways to find them.',
> +      '- Ask for help in [the Discourse thread for PRs that need help](https://discourse.nixos.org/t/prs-in-distress/3604) or in [our Matrix room](https://matrix.to/#/#nix:nixos.org).',
> +      '- See [I opened a PR, how do I get it merged?](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#i-opened-a-pr-how-do-i-get-it-merged) in the contributing guide for what to expect and how to help reviewers.',
> +      '',
> +      'If nothing happens, this pull request will be automatically converted to a draft in about one month. You can mark it as ready for review again at any time once the conflict is resolved.',

How about something like:
```suggestion
      `If no action is taken, this pull request will be automatically marked as a draft in ${NUDGE_TO_DRAFT_DAYS} days. You can un-draft at any time, once you believe the PR is ready to be merged.`,
```
?
