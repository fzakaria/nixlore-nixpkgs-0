From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Sat, 07 Mar 2026 00:51:11 +0000
Message-ID: <495531.rc2898559546@nixpkgs.nixlore.dev>
In-Reply-To: <495531.rc2898419662@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.rc2898419662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2898559546
X-GitHub-Login: mdaniels5757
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

> --name-only should be easier to parse than --numstat, it outputs a plain list of touched files.

Ooh, that's much better. Thanks for letting me know about that option.

> We could suppress the subject, to avoid needing slice post-processing. 

We need the subject, though. Are you suggesting making two separate git calls, one for the subject and one for the files? I suspect that's worse performance-wise.
