From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Fri, 22 Aug 2025 19:44:59 +0000
Message-ID: <435929.rc2294561648@nixpkgs.nixlore.dev>
In-Reply-To: <435929.rc2294422434@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.rc2294422434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2294561648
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

> One question: how does this work when a successful status check was already posted, but we now have a (subsequent) cancelled or failing run? Can we "delete" the old status check or post a "failure" instead? Will it be automatically invalidated somehow?

Each status check is part of the same "check suite" as the workflow it originates from. This means they always come and go together. For example, we already use this status check thing for the Eval numbers (Eval Summary). I have never seen two Eval Summaries at the same time - when the workflow is run again, the old one goes away. This only really applies to open/close scenarios with the same commit anyway, because when each of these check suites is attached to a commit. So when you force push, you will *certainly* get a new, clean slate.

So I don't think there is any problem with that.

> IDK how this will work with cancelled workflows. Ideally we'd want a subsequent cancelled run to remove or fail a prior "successful" status check. But I don't think that's possible to implement _reliably_?

I think this will just work the same way than the above. We never see any of the cancelled workflow's jobs in the check list after force pushes etc. - so that's all good.
