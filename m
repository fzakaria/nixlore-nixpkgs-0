From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/bot: allow maintainer merges after committer approval
Date: Sun, 02 Nov 2025 16:06:09 +0000
Message-ID: <451362.rc2484883956@nixpkgs.nixlore.dev>
In-Reply-To: <451362.rc2484766198@nixpkgs.nixlore.dev>
References: <451362@nixpkgs.nixlore.dev> <451362.rc2484766198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451362#discussion_r2484883956
X-GitHub-Login: wolfgangwalther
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

Added a comment.
