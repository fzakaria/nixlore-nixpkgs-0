From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Sun, 25 Jan 2026 12:01:42 +0000
Message-ID: <456481.rc2725438329@nixpkgs.nixlore.dev>
In-Reply-To: <456481.rc2694860008@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.rc2694860008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2725438329
X-GitHub-Login: infinisil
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

Good catch! Yeah that's a mistake, I'll change it to the following to keep the same style throughout:

```suggestion
  if (non_requested_reviewers.size === 0 && non_requested_team_reviewers.size === 0) {
```
