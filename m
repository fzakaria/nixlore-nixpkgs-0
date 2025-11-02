From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sun, 02 Nov 2025 10:01:58 +0000
Message-ID: <457652.rc2484681445@nixpkgs.nixlore.dev>
In-Reply-To: <457652.rc2483996188@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.rc2483996188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484681445
X-GitHub-Login: wolfgangwalther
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

I refactored the checklist stuff, so that this condition can now easily be checked for labeling only. It won't appear in the comments anymore.
