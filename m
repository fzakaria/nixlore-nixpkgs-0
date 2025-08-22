From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: parallelize checkout of multiple commits on tmpfs
Date: Fri, 22 Aug 2025 07:44:34 +0000
Message-ID: <435526.rc2292984480@nixpkgs.nixlore.dev>
In-Reply-To: <435526.rc2292959252@nixpkgs.nixlore.dev>
References: <435526@nixpkgs.nixlore.dev> <435526.rc2292959252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435526#discussion_r2292984480
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -13,39 +13,88 @@ inputs:
> [...]
> +            await run('mkdir', path)
> +            switch (process.env.RUNNER_OS) {
> +              case 'macOS':
> +                await run('sudo', 'mount_tmpfs', path)
> +                // macOS creates this hidden folder to log file system activity.
> +                // This trips up git when adding a worktree below, because the target folder is not empty.
> +                await run('sudo', 'rm', '-rf', join(path, '.fseventsd'))
> +                break

Working on a fix in #435806.
