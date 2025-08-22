From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actions/checkout: parallelize checkout of multiple commits on tmpfs
Date: Fri, 22 Aug 2025 07:31:54 +0000
Message-ID: <435526.rc2292959252@nixpkgs.nixlore.dev>
In-Reply-To: <435526.patch.4b4aa628da83@nixpkgs.nixlore.dev>
References: <435526@nixpkgs.nixlore.dev> <435526.patch.4b4aa628da83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435526#discussion_r2292959252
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

This part doesn't work too well for MacOS, yet.

https://github.com/NixOS/nixpkgs/actions/runs/17147656253/job/48646939225
https://github.com/NixOS/nixpkgs/actions/runs/17146824086/job/48644655746
https://github.com/NixOS/nixpkgs/actions/runs/17146214373/job/48643006331

All the same error:

```
fatal: 'untrusted' already exists
```

(alternatively "pinned")

The problem here is that either darwin recreates the `.fseventsd` folder or creates other files/folders in there - which makes git unhappy.

A better fix might be to mount a single tmpfs and create subdirectories on it for the checkouts.
