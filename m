From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "ci: update pinned"
Date: Sat, 04 Apr 2026 04:25:02 +0000
Message-ID: <506437.rc3035101434@nixpkgs.nixlore.dev>
In-Reply-To: <506437.patch.8adaa85a7c56@nixpkgs.nixlore.dev>
References: <506437@nixpkgs.nixlore.dev> <506437.patch.8adaa85a7c56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506437#discussion_r3035101434
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -95,15 +95,11 @@ runs:
>            // This would fail without --refetch, because the we had a partial clone before, but changed it above.
>            await run('git', 'fetch', '--depth=1', '--refetch', 'origin', ...(commits.map(({ sha }) => sha)))
>  
> -          // Checking out onto tmpfs takes 1s and is faster by at least factor 10x.
> +          // On Linux, checking out onto tmpfs takes 1s and is faster by at least 10x.
> +          // We can't do this on Darwin anymore: see https://github.com/NixOS/nixpkgs/pull/506437

I wonder if something like this would add further context for anyone confused in the future?

```suggestion
          // Currently, on Darwin we can only allocate 3.5GB, which isn't enough. 
          // See https://github.com/NixOS/nixpkgs/pull/506437
```
