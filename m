From: "dyegoaurelio" <dyegoaurelio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Tue, 20 Jan 2026 16:31:09 +0000
Message-ID: <480395.rc2709142555@nixpkgs.nixlore.dev>
In-Reply-To: <480395.rc2702758185@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.rc2702758185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2709142555
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -89,8 +100,23 @@ runs:
>            }
>  
>            // Create all worktrees in parallel.
> -          await Promise.all(commits.map(async ({ sha, path }) => {
> +          await Promise.all(commits.filter(({ path }) => Boolean(path)).map(async ({ sha, path }) => {

how about this
```ts
await Promise.all(
  commits
    .filter(({ path }) => Boolean(path))
    .map(async ({ sha, path }) => {
      await run('git','worktree','add',join('nixpkgs', path),sha,'--no-checkout')
      await run('git','-C',join('nixpkgs', path),'sparse-checkout','disable')
      await run('git', '-C', join('nixpkgs', path), 'checkout', '--progress')
    })
)
```
