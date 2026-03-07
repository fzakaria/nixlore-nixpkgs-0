From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/github-script/lint-commits: error when conventional commit format is used
Date: Sat, 07 Mar 2026 01:08:01 +0000
Message-ID: <495531.rc2898588923@nixpkgs.nixlore.dev>
In-Reply-To: <495531.rc2898453951@nixpkgs.nixlore.dev>
References: <495531@nixpkgs.nixlore.dev> <495531.rc2898453951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495531#discussion_r2898588923
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/get-pr-commit-details.js b/ci/github-script/get-pr-commit-details.js
> @@ -0,0 +1,111 @@
> [...]
> +  return await execFile('git', args)
> +}
> +
> +/**
> + * Gets the SHA, subject and changed files for each commit in the given PR.
> + *
> + * Don't use GitHub API at all: the "list commits on PR" endpoint has a limit
> + * of 250 commits and doesn't return the changed files.

I measured, and the performance cost isn't too bad for 1-commit PRs (from 1 second before to 5 seconds after). It's a bit worse for larger PRs (2 seconds to 12 seconds for a 32-commit PR). It seems to top out at about 12 seconds, though (see below).

Note that we were using git fetch for only the most expensive (>250 commits) PRs before, and we call it a constant number of times (albeit requesting a number of commits that scales linearly one of those times).

And the commit-linting job is not exactly a bottleneck: it runs in parallel with the eval jobs, and even on a 1200-commit PR, the script itself takes only 13 seconds to run.

So although we could go with fetching only suspicious commits on small PRs, I'm inclined to say that despite the large *relative* improvement this could (or could not!) provide, the *absolute* improvement of 4-10 seconds is not worth the complexity.
