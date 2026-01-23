From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci: auto add '8.has: package (new)' and '8.has: package (update)' labels
Date: Fri, 23 Jan 2026 23:11:09 +0000
Message-ID: <482478.rc2723147343@nixpkgs.nixlore.dev>
In-Reply-To: <482478.rc2714811696@nixpkgs.nixlore.dev>
References: <482478@nixpkgs.nixlore.dev> <482478.rc2714811696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482478#discussion_r2723147343
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -99,16 +99,13 @@ runs:
> [...]
> -                await run('git', 'worktree', 'add', join('nixpkgs', path), sha, '--no-checkout')
> -                await run('git', '-C', join('nixpkgs', path), 'sparse-checkout', 'disable')
> -                await run('git', '-C', join('nixpkgs', path), 'checkout', '--progress')
> -              })
> -          )
> +          // Create worktrees sequentially to avoid git lock conflicts.
> +          // Parallel worktree creation can fail with "failed to read .git/worktrees/.../commondir".
> +          for (const { sha, path } of commits.filter(({ path }) => Boolean(path))) {

dropped that commit
