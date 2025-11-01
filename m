From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sat, 01 Nov 2025 23:40:15 +0000
Message-ID: <457652.rc2484007715@nixpkgs.nixlore.dev>
In-Reply-To: <457652.rc2483996188@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.rc2483996188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484007715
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

> but this won't help for labeling

I think this user-facing comment and the internals of how we implement labeling are two separate issues, right?

I don't see why "we need it for labeling" should imply "we need to include it in the comment's checklist unconditionally".
