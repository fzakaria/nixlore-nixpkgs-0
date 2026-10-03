From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci: nudge and draft stale merge-conflicted PRs
Date: Sat, 03 Oct 2026 21:51:09 +0000
Message-ID: <534652.rc4174999238@nixpkgs.nixlore.dev>
In-Reply-To: <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
References: <534652@nixpkgs.nixlore.dev> <534652.patch.82749e5ca93b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534652#discussion_r4174999238
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/stale-conflict.ts b/ci/github-script/stale-conflict.ts
> @@ -0,0 +1,228 @@
> [...]
> +
> +    await github.rest.issues.createComment({
> +      ...context.repo,
> +      issue_number: item.number,
> +      body: [
> +        'This pull request has been marked as a draft because the merge conflict was not resolved after the previous reminder.',
> +        '',
> +        'You can un-draft at any time, once you believe the PR is ready to be merged.',

Question: Does this mean that if the bot marks PR as draft, the human undrafts it (but is not quick enough to resolve merge conflicts), and then, in 10 minutes, the bot will draft PR again?
