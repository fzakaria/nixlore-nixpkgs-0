From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Thu, 15 Jan 2026 15:31:12 +0000
Message-ID: <456481.rc2694860008@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2694860008
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -97,29 +96,61 @@ async function handleReviewers({
> [...]
> +    .difference(teams_reached)
> +  log(
> +    'reviewers - non_requested_team_reviewers',
> +    Array.from(non_requested_team_reviewers).join(', '),
> +  )
>  
> -  if (non_requested_reviewers.size === 0) {
> +  if (non_requested_reviewers.size && non_requested_team_reviewers.size === 0) {

I don't quite follow this.

This if-branch logs "has reviewer changes: false (skipped)" and then skips requesting any reviews. Shouldn't the condition be:


```suggestion
  if (non_requested_reviewers.size + non_requested_team_reviewers.size === 0) {
```

?

As it stands, it will post the "skipped" log only when `non_requested_reviewers` is _non_-empty and `non_requested_team_reviewers` _is_ empty.
