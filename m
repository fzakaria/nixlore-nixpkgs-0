From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Sun, 02 Nov 2025 11:23:58 +0000
Message-ID: <451362.rc2484766198@nixpkgs.nixlore.dev>
In-Reply-To: <451362.patch.ffdc8205e5bf@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev> <451362.patch.ffdc8205e5bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#discussion_r2484766198
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -39,25 +22,57 @@ async function runChecklist({ github, context, pull_request, maintainers }) {
> [...]
>  
> +  const approvals = new Set(
> +    events
> +      .filter(
> +        ({ event, state, commit_id }) =>
> +          event === 'reviewed' &&
> +          state === 'approved' &&
> +          commit_id === pull_request.head.sha,

Ref:

> > > This kind of approval must IMO be invalidated if the author push changes to the PR.
> > 
> > 
> > Yes, agreed.
> 
> This is actually trivially possible: review/approval events in the PR timeline have a `commit_id` field, which refers to the SHA of the approved head commit. We can only count approvals for the _current_ head SHA.
> -- https://github.com/NixOS/nixpkgs-merge-bot/issues/232#issuecomment-3394339563

(Maybe this subtle but important detail deserves a comment?)
