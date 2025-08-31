From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CONTRIBUTING: review and merge conventions
Date: Sun, 31 Aug 2025 15:09:38 +0000
Message-ID: <438686.rc2312507971@nixpkgs.nixlore.dev>
In-Reply-To: <438686.rc2312501460@nixpkgs.nixlore.dev>
References: <438686@nixpkgs.nixlore.dev> <438686.rc2312501460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438686#discussion_r2312507971
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -526,8 +526,14 @@ While this potentially can be understood by reading code, PR discussion or upstr
> [...]
>  
> -Pull requests should not be squash-merged, as this discards information including detail from commit messages, GPG signatures, and authorship.
> -Many pull requests don't make sense as a single commit anyway.
> +## Merge conventions
> +
> +To make changes on commit structure and commit messages or apply simple suggestions, committers are encouraged to [checkout the PR](https://cli.github.com/manual/gh_pr_checkout) and push directly to the contributor's branch before merging.
> +Contributors should be given reasonable time to resolve those issues themselves before doing so.
> +If a contributor does not want committers to push to their branch, they must uncheck the "Allow edits and access to secrets by maintainers" box explicitly.

> This set of recommendations entail more work for the committer than simply squash merging.

Squash merging will not be possible anymore when the Merge Queue is enabled. What alternative do you propose?

> They are also ambiguous: Should I always first ask the author to make the changes themselves, or should just go ahead and push the fix myself?

Not sure what's ambiguous about that - ofc you would comment on these first. You currently would not squash merge while in the author is still responsive, right? In that case it makes much more sense to tell them what to do, so they can learn and not just do it for them.

> If it is the former: am I then expected to come back to the PR after a timeout and then push the changes myself and merge? That requires me to essentially put every PR i review into my calendar.

See above; when the author is still working on their PR, they should do it.

Imho, this whole scenario comes up when you review a PR that has been abandoned - and your conclusion is: Hey, with a few small fixes, I can merge this.

> After force-pushing a trivial fixup, like rewording a commit message: am I expected to wait 6+ hours for the linux ofborg builds before merging? The push essentially wipes the old green checkmarks which means I can't prove I did due diligence.

You can enable auto-merge after pushing. This will not wait for ofborg, but at least won't cost you time waiting for CI to finish. You could also leave a comment along the lines of "ofborg built fine on `<current-HEAD-SHA>`, just fixed the commit message and merged". People should be able to click on the current head commit and see the checks (including ofborg) for it. They could also click the "compare" button that appears on a force push and check which changes you made (as long as you didn't need to rebase the whole thing due to merge conflicts).
