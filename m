From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/bot: migrate nixpkgs-merge-bot to GHA
Date: Thu, 30 Oct 2025 10:46:11 +0000
Message-ID: <451168.c3467306433@nixpkgs.nixlore.dev>
In-Reply-To: <451168@nixpkgs.nixlore.dev>
References: <451168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451168#issuecomment-3467306433
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After talking through various failure modes with @emilazy, I marked this as draft. Will try to implement something not based on the scheduled workflow, but run directly in the PR.

This did not turn out well, because I'm hitting many more complications when trying to run this in each PR.

Here's a summary of what happened since. I discussed the following failure modes / improvements with Emily:
- The merge bot would provide better UX if the job that actually merges after the comment is posted, would run in the PR's context - and thus appear in the PR's checklist. If it fails - the user would have a visible link to the job log immediately, in the PR's checklist. That's a nice idea indeed, but hard to put in practice: To get the actual job to run in the PRs context, the only way I found was to use a job that is triggered on the regular `pull_request_target` events - and then to *re-run* that job on merge. Initially it would just skip execution, but when re-run it would pick up the merge comment and act. While this would all work - it would also mean that the related workflow file would always stay the one that was currently on the target branch *when that PR event happened*. So for a PR that was opened a few months ago, this would always use the merge bot logic from a few months ago - and fixing merge bot logic afterwards would require re-running CI. In some cases this might be annoying - in other cases (when the merge bot merges more than it should) it's a security risk. In the end I decided against that approach - we can still look into posting status checks in the check list instead of / in addition to the comments we currently do, later.
- The current implementation in this PR always takes the maintainers who are allowed to merge from the PR's Eval results. That means they might be quite outdated for older PRs. This is a regression compared to the current merge-bot, which always takes the latest maintainer info from the target branch (or always master? not sure). It is also a potential security problem, because in cases of abuse, there is no quick way of retracting someone's merge permissions via the bot, without re-running CI for all related PRs. We discussed the following to deal with that:
  - First of all, the (new) merge-bot should check whether the maintainer is actually part of the nixpkgs-maintainers team, before merging. This makes sense, because all our privileges ("write" for committers) are actually tied to GitHub - so we should do the same check for maintainers. This will allow to remove a maintainer from that team and thus revoking their privileges immediately - without having to propagate the change to the maintainers list to all target branches or even to all PRs. This is a limitation of the current merge-bot, too, and is independent of whether we run this in the PR or via schedule in the future.
  - Furthermore, we should always take the maintainer information from the target branch *at the time of posting the comment*, not from when Eval on the PR ran. Doing this in a PR-based workflow, would have made this easy, because that could have just checked out the target branch and ran Nix on it, similar to the current nixpkgs-merge-bot implementation. In the scheduled workflow, this is not as easy, because this job would potentially have to checkout a few target branches, as it works on multiple PRs at once. This, plus the installation of Nix - will take time, which we should really try to limit for a job that runs every 10 minutes. Thus, I came up with #456965, which will just store a map of maintainers as artifact on the target branch latest workflow run. The scheduled job can download this and use up-to-date maintainer information - not just for the merge-bot, but later also for reviewer requests and labeling itself.

With this in mind, I will proceed with the approach in this PR in general. I will most likely keep the scheduled approach compared to running the merge-bot in the `issue_comment` or `workflow_run` (via `pull_request_review`) events directly. While the latter would provide more instant UX, I'll have to see whether it would actually allow to simplify things.. or whether they'd actually become more complex instead.
