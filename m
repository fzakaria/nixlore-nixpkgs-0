From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sat, 01 Nov 2025 23:27:47 +0000
Message-ID: <457652.rc2483996188@nixpkgs.nixlore.dev>
In-Reply-To: <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2483996188
X-GitHub-Login: emilazy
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

This is quite an unwieldy message for what seems like the least “relevant” criterion. Is this check strictly redundant to the other checks (i.e. it will never fail when the others pass), or is it actually checking something that isn’t covered by others?
