From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/reviewers: revoke stale review requests
Date: Wed, 13 May 2026 21:25:48 +0000
Message-ID: <519758.rc3237544500@nixpkgs.nixlore.dev>
In-Reply-To: <519758.patch.2d34258228fc@nixpkgs.nixlore.dev>
References: <519758@nixpkgs.nixlore.dev> <519758.patch.2d34258228fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519758#discussion_r3237544500
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -149,37 +158,101 @@ async function handleReviewers({
> [...]
>    log('reviewers - teams_not_yet_reached', teams_not_yet_reached.join(', '))
>  
> -  if (
> -    users_not_yet_reached.length === 0 &&
> -    teams_not_yet_reached.length === 0
> -  ) {
> +  // Bots identities whose review requests we may auto-revoke.
> +  const revokable_requesters = ['github-actions[bot]', 'nixpkgs-ci[bot]']

Also `nixpkgs-branch-check[bot]`, `nixpkgs-commit-check[bot]`, and `nixpkgs-manual-edit-check[bot]`.
