From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script/prepare: init from actions/get-merge-commit
Date: Wed, 20 Aug 2025 12:34:23 +0000
Message-ID: <434541.rc2288024904@nixpkgs.nixlore.dev>
In-Reply-To: <434541.rc2287975492@nixpkgs.nixlore.dev>
References: <434541@nixpkgs.nixlore.dev> <434541.rc2287975492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434541#discussion_r2288024904
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -1,18 +1,19 @@
>  module.exports = async function ({ github, context, core }) {
> +  const pull_number = context.payload.pull_request.number
> +
>    for (const retryInterval of [5, 10, 20, 40, 80]) {
> -    console.log('Checking whether the pull request can be merged...')
> +    core.info('Checking whether the pull request can be merged...')

> `ci/github-script/prepare: refactor` could be more specific. I.e. mention that the refactoring is about using the `core` loggers.

It's more than just the loggers, though. It also uses `...context.repo` instead of separate `owner` and `repo` and factors out the `pull_number` upfront.
