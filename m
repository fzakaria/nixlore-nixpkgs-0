From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/github-script/merge: various improvements
Date: Sun, 02 Nov 2025 16:32:47 +0000
Message-ID: <457652.rc2484895246@nixpkgs.nixlore.dev>
In-Reply-To: <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
References: <457652@nixpkgs.nixlore.dev> <457652.patch.84d6678f3bfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457652#discussion_r2484895246
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -45,19 +27,39 @@ async function runChecklist({ github, context, pull_request, maintainers }) {
> [...]
> -    'PR authored by r-ryantm or committer.':
> -      pull_request.user.login === 'r-ryantm' ||
> -      (await committers).has(pull_request.user.id),
> -    'PR has maintainers eligible for merge.': eligible.size > 0,
> +    'PR touches only packages in `pkgs/by-name/`.': allByName,
> +    'PR is at least one of:': {
> +      'Authored by a committer.': committers.has(pull_request.user.id),
> +      'Created by r-ryantm.': pull_request.user.login === 'r-ryantm',

What was your thought process behind a committer "authoring" while r-ryantm is "creating"? Maybe "created" is a better word, but I would've expected it to be consistent on both lines.

(Same question for the README change)
