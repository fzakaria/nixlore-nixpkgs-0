From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{merge_group,pr}: fail status check explicitly
Date: Thu, 11 Sep 2025 18:07:47 +0000
Message-ID: <442118.rc2341955994@nixpkgs.nixlore.dev>
In-Reply-To: <442118.rc2341939778@nixpkgs.nixlore.dev>
References: <442118@nixpkgs.nixlore.dev> <442118.rc2341939778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442118#discussion_r2341955994
X-GitHub-Login: wolfgangwalther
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

Yeah, so I *do* want to include `cancelled` states. If any of the jobs fails due to a timeout... we certainly don't want to have the merge queue wait for the expiry of the status check. So yes, I think always is the right thing to do.
