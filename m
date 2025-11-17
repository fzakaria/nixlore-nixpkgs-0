From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Mon, 17 Nov 2025 02:12:25 +0000
Message-ID: <451362.rc2532455224@nixpkgs.nixlore.dev>
In-Reply-To: <451362.patch.ffdc8205e5bf@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev> <451362.patch.ffdc8205e5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#discussion_r2532455224
X-GitHub-Login: dotlambda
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

Shouldn't we also check that other properties like the target branch were not changed? Maybe even the PR title since that appears in the commit message.
