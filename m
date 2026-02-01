From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] First-class GitHub team reviews (reverted)
Date: Sun, 01 Feb 2026 03:56:38 +0000
Message-ID: <456481.rc2750492197@nixpkgs.nixlore.dev>
In-Reply-To: <456481.patch.193deb853344@nixpkgs.nixlore.dev>
References: <456481@nixpkgs.nixlore.dev> <456481.patch.193deb853344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456481#discussion_r2750492197
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
> @@ -6,45 +6,46 @@ async function handleReviewers({
> [...]
>    pull_request,
>    reviews,
> -  maintainers,
> +  user_maintainers,
> +  team_maintainers,
>    owners,
> -  getTeamMembers,
>    getUser,

**Bug: Missing `getTeam` parameter**

The function uses `getTeam` on line 94, but it's not declared in the parameter list. This will cause a `ReferenceError: getTeam is not defined` at runtime.

Should be:
```suggestion
  getUser,
  getTeam,
})
```
