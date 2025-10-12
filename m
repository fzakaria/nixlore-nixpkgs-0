From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/bot: allow maintainers to merge backports
Date: Sun, 12 Oct 2025 12:32:28 +0000
Message-ID: <451324.rc2423850382@nixpkgs.nixlore.dev>
In-Reply-To: <451324.patch.91c4d9236b2b@nixpkgs.nixlore.dev>
References: <451324@nixpkgs.nixlore.dev> <451324.patch.91c4d9236b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451324#discussion_r2423850382
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
> @@ -39,16 +41,14 @@ async function runChecklist({ github, context, pull_request, maintainers }) {
> [...]
> -    'PR targets one of the allowed branches: master, staging, staging-next.': [
> -      'master',
> -      'staging',
> -      'staging-next',
> -    ].includes(pull_request.base.ref),
> +    'PR targets development branch.': classify(
> +      pull_request.base.ref,
> +    ).type.includes('development'),

This approach is different from the one discussed in https://github.com/NixOS/nixpkgs-merge-bot/pull/204#discussion_r2301829421.

We might want to block merges into EOL stable branches in general via branch protection rules - but I consider this out of scope for here.
