From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sat, 01 Nov 2025 22:25:26 +0000
Message-ID: <457652.rc2483977650@nixpkgs.nixlore.dev>
In-Reply-To: <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2483977650
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -217,19 +218,20 @@ async function handleMerge({
> [...]
> +      'Requirements to merge this PR with `@NixOS/nixpkgs-merge-bot merge`:',
>        ...Object.entries(checklist).map(
>          ([msg, res]) => `- :${res ? 'white_check_mark' : 'x'}: ${msg}`,
>        ),
> -      `- :${canUseMergeBot ? 'white_check_mark' : 'x'}: ${comment.user.login} can use the merge bot.`,
> -      `- :${isEligible ? 'white_check_mark' : 'x'}: ${comment.user.login} is eligible to merge changes to the touched packages.`,
> +      `- :${isMaintainer ? 'white_check_mark' : 'x'}: ${comment.user.login} is a member of the [nixpkgs-maintainers](https://github.com/orgs/NixOS/teams/nixpkgs-maintainers) team.`,
> +      `- :${isEligible ? 'white_check_mark' : 'x'}: ${comment.user.login} is eligible to merge changes to all touched packages.`,

Should this be more explicit?

```suggestion
      `- :${isEligible ? 'white_check_mark' : 'x'}: ${comment.user.login} is a maintainer of all touched packages.`,
```

Or is it intentionally vague to allow for future changes to eligibility?
