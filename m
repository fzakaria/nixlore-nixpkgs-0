From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Sun, 01 Feb 2026 03:56:38 +0000
Message-ID: <456481.rc2750492199@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2750492199
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -55,76 +56,108 @@ async function handleReviewers({
> [...]
> +          }
> +        }),
> +      )
> +    ).filter(Boolean),
> +  )
> +  log('reviewers - teams_to_reach', Array.from(teams_to_reach).join(', '))
> +
> +  if (users_to_reach.length + teams_to_reach.length > 15) {

**Bug: `Set.length` doesn't exist**

`users_to_reach` and `teams_to_reach` are `Set` objects, which have `.size`, not `.length`. This check will always evaluate `undefined + undefined > 15` which is `false`, so the "too many reviewers" safety check will never trigger.

Should be:
```suggestion
  if (users_to_reach.size + teams_to_reach.size > 15) {
```
