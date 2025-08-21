From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: parallelize checkout of multiple commits on tmpfs
Date: Thu, 21 Aug 2025 19:54:06 +0000
Message-ID: <435526.rc2292005462@nixpkgs.nixlore.dev>
In-Reply-To: <435526.rc2291517936@nixpkgs.nixlore.dev>
References: <435526@nixpkgs.nixlore.dev> <435526.rc2291517936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435526#discussion_r2292005462
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -13,39 +13,88 @@ inputs:
> [...]
> +          await Promise.all(commits.map(async ({ sha, path }) => {
> +            // Checking out onto tmpfs takes 1s and is faster by at least factor 10x.
> +            await run('mkdir', path)
> +            switch (process.env.RUNNER_OS) {
> +              case 'macOS':
> +                await run('sudo', 'mount_tmpfs', path)
> +                // macOS creates this hidden folder to log file system activity.
> +                // This throws up git when adding a worktree below, because the target folder is not empty.

No need to be sorry, we have auto-merge! Not a problem! :)
