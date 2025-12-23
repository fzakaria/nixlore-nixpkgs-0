From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create bore nixos module
Date: Tue, 23 Dec 2025 02:01:13 +0000
Message-ID: <472353.c3684773595@nixpkgs.nixlore.dev>
In-Reply-To: <472353@nixpkgs.nixlore.dev>
References: <472353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472353#issuecomment-3684773595
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And if I need to make any further changes after the fact (say another reviewer wants me to change the tests), should I just rebase those commits back into the `nixos/tests` commit? Or should I wait until all reviewers are done before doing the reset + recommit strategy?

This comes down to your personal workflow, but most reviewers will expect to see the commits rebased/amended when you make the change.

Personally, I like to use `--fixup` commits combined with `--autosquash` interactive rebases. If you're careful that your fixup commit only contains changes relevant to the commit it's fixing up, then that can be a simple workflow.

Such fixup commits can either be pushed up to the PR; they demonstrate you _plan_ to squash the change if it is accepted. Or you can do the rebase/squash before pushing; this leaves the PR in a "merge-ready" state, which is usually best.

Another alternative approach is to use `break` and `edit` in an interactive rebase and go through and edit the changes in the actual commit; usually this means stopping the rebase at a commit and using `git commit --amend` to make changes, then using `git rebase --continue` when done.

Then there are tools like `lazygit` that offer an alternative workflow for doing similar things.

(I'll minimise these comments as off-topic later, so the thread isn't too noisy)
