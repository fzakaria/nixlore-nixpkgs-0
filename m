From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Thu, 21 Aug 2025 15:48:02 +0000
Message-ID: <435596.rc2291470813@nixpkgs.nixlore.dev>
In-Reply-To: <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.patch.87d9b08ffbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2291470813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
> @@ -24,6 +25,133 @@ module.exports = async ({ github, context, core }) => {
> [...]
> +        `The PR's base branch is set to \`${current.branch}\`, but ${current.commits === 10000 ? 'at least 10000' : current.commits - real.commits} commits from the \`${real.branch}\` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:`,
> +        `- If the changes should go to the \`${real.branch}\` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).`,
> +        `- If the changes should go to the \`${current.branch}\` branch, rebase your PR onto the correct merge-base:`,
> +        '  ```bash',
> +        `  # git rebase --onto \$(git merge-base upstream/${current.branch} HEAD) \$(git merge-base upstream/${real.branch} HEAD)`,
> +        `  git rebase --onto ${current.sha} ${real.sha}`,
> +        `  git push --force-with-lease`,
> +        '  ```',

The commands given in this comment should be the same as in `verify-base-branch.sh` earlier, but I'm hoping we can improve on them. I tried, and currently the `--onto` commit is not well chosen.

Example:
- My branch is branched off of release-25.05.
- My PR is targeting master.

I get this:
```
git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/release-25.05 HEAD)
```
While this "works" in the sense of "the PR will not contain bad commits afterwards", this is likely to lead to conflicts both during the rebase and then in the PR as well (the reverse of those earlier conflicts). That's because the merge-base for `upstream/master HEAD` is actually **branch-off for release-25.05** and *both* branches (master and release) have advanced in the meantime. Considering backports, I might be rebasing over conflicts where a similar change has been made later in both branches.

In my concrete example, the only commit of my PR above was an update to `ci/pinned.json`. Now, with this rebase command, I hit a conflict, because this file didn't even exist in the merge-base that I rebased onto. I can't even solve this conflict properly, because when I keep the file away, my entire commit is gone - I only had this change!

What I think we should be telling users instead in this case would be to:
```
git rebase --onto upstream/master $(git merge-base upstream/release-25.05 HEAD)
```
This would work better. I can see where the previous approach likely came from, and that's when dealing with staging/master changes. In that case, it might be more helpful to actually target a merge-base between master and staging first, for fewer rebuilds. But even in that case... I'd say the Nr. 1 priority should be to not let the contributor lose changes due to too many conflicts. Thus, I'd say we should always do `--onto <target>`.

cc @infinisil, I'd like to know your opinion, too, as the one who wrote `verify-base-branch.sh`.
