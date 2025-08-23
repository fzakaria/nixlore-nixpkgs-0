From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Sat, 23 Aug 2025 10:18:18 +0000
Message-ID: <435929.rc2295700253@nixpkgs.nixlore.dev>
In-Reply-To: <435929.rc2294422434@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.rc2294422434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2295700253
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -15,19 +15,29 @@ jobs:
>        mergedSha: ${{ github.event.merge_group.head_sha }}
>        targetSha: ${{ github.event.merge_group.base_sha }}
>  
> -  # This job's only purpose is to serve as a target for the "Required Status Checks" branch ruleset.
> +  # This job's only purpose is to create the target for the "Required Status Checks" branch ruleset.

> Got it. I guess I mis-interpreted your commit message as _we are kinda "skipping" the `no PR failures` status check_, but what you're actually saying is that we're skipping the `no-pr-failures` job that posts that status check.

I clarified the commit message to say "... properly skip the `unlock` job for ...".
