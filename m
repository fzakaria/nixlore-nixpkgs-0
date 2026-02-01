From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Sun, 01 Feb 2026 03:56:38 +0000
Message-ID: <456481.rc2750492200@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2750492200
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -55,76 +56,108 @@ async function handleReviewers({
> [...]
> +    ).filter(Boolean),
> +  )
> +  log('reviewers - teams_to_reach', Array.from(teams_to_reach).join(', '))
> +
> +  if (users_to_reach.length + teams_to_reach.length > 15) {
>      core.warning(
> -      `Too many reviewers (${reviewers.join(', ')}), skipping review requests.`,
> +      `Too many reviewers (users: ${users_to_reach.join(', ')}, teams: ${teams_to_reach.join(', ')}), skipping review requests.`,

**Bug: `Set.join()` doesn't exist**

Sets don't have a `.join()` method. If this code path ever ran, it would throw `TypeError: users_to_reach.join is not a function`.

Should be:
```suggestion
      `Too many reviewers (users: ${Array.from(users_to_reach).join(', ')}, teams: ${Array.from(teams_to_reach).join(', ')}), skipping review requests.`,
```
