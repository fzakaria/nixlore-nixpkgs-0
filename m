From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: evaluate ci/pinned.json changes at their commit
Date: Sun, 18 Jan 2026 22:01:56 +0000
Message-ID: <480395.rc2702759018@nixpkgs.nixlore.dev>
In-Reply-To: <480395.patch.4787f35ede84@nixpkgs.nixlore.dev>
References: <480395@nixpkgs.nixlore.dev> <480395.patch.4787f35ede84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480395#discussion_r2702759018
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -89,8 +100,23 @@ runs:
> [...]
>            }))
> +
> +          // Apply pin bump to untrusted worktree
> +          if (pin_bump_sha) {
> +            console.log('Applying untrusted ci/pinned.json bump:', pin_bump_sha)
> +            try {
> +              await run('git', '-C', join('nixpkgs', 'untrusted'), 'cherry-pick', '--no-commit', pin_bump_sha)
> +            } catch {

Note: For simplicity I chose to catch any error. If we know the exit code for "cannot apply" we could check it if preferred.
