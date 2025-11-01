From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sat, 01 Nov 2025 23:36:58 +0000
Message-ID: <457652.rc2484001787@nixpkgs.nixlore.dev>
In-Reply-To: <457652.rc2483996188@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.rc2483996188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484001787
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -45,19 +45,23 @@ async function runChecklist({ github, context, pull_request, maintainers }) {
> [...]
> -      (await committers).has(pull_request.user.id),
> -    'PR has maintainers eligible for merge.': eligible.size > 0,
> +    'PR is at least one of:': {
> +      'Authored by committer.': (await committers).has(pull_request.user.id),
> +      'Authored by r-ryantm.': pull_request.user.login === 'r-ryantm',
> +    },
> +    [`PR has ${eligible.size} maintainer(s) eligible to merge changes to all touched packages.`]:
> +      eligible.size > 0,

IIUC, the motivation is to express whether or not there are _any_ edible users, particularly in cases where the user in question is _not_ eligible.

I agree, this isn't really relevant when the user in question _is_ eligible.

I also suggested (in DMs) that it'd be better to list the users who are eligible, rather than simply stating "3 users can merge".

The issue here is we only have the maintainers' github _IDs_, not their usernames. We'd have to lookup each username separately via `GET /user/:id`, which eats into our ratelimit for little benefit.

Maybe that's not a big deal if we only do it when the current user isn't eligible, since that _should_ be fairly rare.

It's questionable whether its worth the complexity, though. Maybe that justifies a separate PR, assuming we want to implement it at all?
