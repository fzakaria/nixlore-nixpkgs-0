From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/reviewers: revoke stale review requests
Date: Thu, 14 May 2026 19:26:33 +0000
Message-ID: <519758.rc3243753437@nixpkgs.nixlore.dev>
In-Reply-To: <519758.rc3237544500@nixpkgs.nixlore.dev>
References: <519758@nixpkgs.nixlore.dev> <519758.rc3237544500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519758#discussion_r3243753437
X-GitHub-Login: MiniHarinn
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

For now yes, but in the future, where other of our bots' identities are interested in requesting reviews for some reason, those review requests will get "managed" by this chunk of code too, potentially leading to revoking other unrelated review requests (unless that logic is also developed and integrated in this file, but that would mean using the `nixpkgs-ci` identity anyway).

A middle ground is to just mint the app slug from the `create-github-app-token` itself. IIRC there's `steps.app-token.outputs.app-slug` + `github-actions[bot]` for testing in forks.
