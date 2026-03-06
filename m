From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Fri, 06 Mar 2026 03:02:18 +0000
Message-ID: <495531.rc2893548184@nixpkgs.nixlore.dev>
In-Reply-To: <495531.patch.58f002f95010@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.patch.58f002f95010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2893548184
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
> @@ -67,68 +46,33 @@ async function checkCommitMessages({ github, context, core, repoPath }) {
> [...]
> +    'perf',
> +    'refactor',
> +    'style',
> +    'test',
> +  ]
> +
> +  const conventionalCommitRegex = new RegExp(
> +    `^(${conventionalCommitTypes.join('|')})!?(\\(.*\\))?!?:`,

TIL that `!` means "breaking change" in conventional commits.
