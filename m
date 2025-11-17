From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Mon, 17 Nov 2025 09:05:47 +0000
Message-ID: <451362.rc2533270093@nixpkgs.nixlore.dev>
In-Reply-To: <451362.rc2532455224@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev> <451362.rc2532455224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#discussion_r2533270093
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -23,11 +24,25 @@ function runChecklist({
> [...]
> +    events
> +      .filter(
> +        ({ event, state, commit_id }) =>
> +          event === 'reviewed' &&
> +          state === 'approved' &&
> +          // Only approvals for the current head SHA count, otherwise authors could push
> +          // bad code between the approval and the merge.
> +          commit_id === pull_request.head.sha,

In general the conditions to make a PR eligible for the merge-bot (automated update, backport, committer creator/approval) are not about "this PR is 100% correct down to the last dot". If they were - we could merge immediately in these cases instead of letting the maintainer merge.

This is about making sure that there is no *actively harmful code introduced* and to catch the *really* bad mistakes. Changing the PR title is certainly not that. You could maybe merge a stdenv rebuild into master by changing the target branch, but it seems like this should be solved on a different level anyway (aka preventing it for anyone, essentially).

TLDR: Maintainers need to be allowed judgement and be trusted to a certain degree as well.
