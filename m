From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{merge_group,pr}: fail status check explicitly
Date: Thu, 11 Sep 2025 18:12:36 +0000
Message-ID: <442118.rc2341969257@nixpkgs.nixlore.dev>
In-Reply-To: <442118.rc2341939778@nixpkgs.nixlore.dev>
References: <442118@nixpkgs.nixlore.dev> <442118.rc2341939778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442118#discussion_r2341969257
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -29,7 +29,7 @@ jobs:
>    # This job's only purpose is to create the target for the "Required Status Checks" branch ruleset.
>    # It "needs" all the jobs that should block the Merge Queue.
>    unlock:
> -    if: github.event_name != 'pull_request'
> +    if: github.event_name != 'pull_request' && always()

Ok, I think that answers my question.

Following up: I'm not 100% sure how `cancelled()` or `always()` would work with a cancelled or timed out workflow run... I know they don't immediately stop when cancelled manually, but I don't know if they'd reliably wait to run jobs that have an `if: always()`...

Still, running it unreliably is better than reliably not running it. 😅
