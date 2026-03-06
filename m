From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Fri, 06 Mar 2026 23:52:38 +0000
Message-ID: <495531.rc2898419662@nixpkgs.nixlore.dev>
In-Reply-To: <495531.patch.58f002f95010@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.patch.58f002f95010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2898419662
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-pr-commit-details.js b/ci/github-script/get-pr-commit-details.js
> @@ -0,0 +1,111 @@
> [...]
> +          \d+\t\d+\t[file path]
> +          [repeat]
> +          [blank line]
> +          ```
> +        */
> +      const result = (
> +        await runGit({
> +          args: ['log', '--format=%s', '--numstat', '-1', sha],

`--name-only` should be easier to parse than `--numstat`, it outputs a plain list of touched files.

We could suppress the subject, to avoid needing `slice` post-processing. Something like `--format=` or `--format=%n` may work, or there may be a dedicated option (`--no-notes`)?
