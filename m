From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Fri, 22 Aug 2025 19:47:11 +0000
Message-ID: <435929.rc2294568491@nixpkgs.nixlore.dev>
In-Reply-To: <435929.rc2294422434@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.rc2294422434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2294568491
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

> One nit with the commit message: "properly skip" is confusing, when "skip" "cancel" (etc) have their own connotations in GHA. Not sure the best phrasing, maybe we could say that we avoid running it at all?

No, "skip" is meant exactly in the GHA way of skipping. In the second commit here we add an `if` condition for that job, which skips it for pull_request triggers. We couldn't do it before, because that would count as success. Now we can. Properly skip. I think that makes sense. Am I missing anything?
