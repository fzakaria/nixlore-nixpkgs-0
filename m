From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Thu, 12 Feb 2026 21:13:43 +0000
Message-ID: <478650.rc2801088296@nixpkgs.nixlore.dev>
In-Reply-To: <478650.patch.7955337377fd@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev> <478650.patch.7955337377fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#discussion_r2801088296
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

I think you can do:
1. fix your second commit to get rid of this irrelevant change
```suggestion
```
2. then assuming `git@github.com:NixOS/nixpkgs.git` is set as `upstream` (`git remote add upstream "git@github.com:NixOS/nixpkgs.git"`), do `git fetch upstream master`
3. then rebase your branch onto the upstream master with `git rebase upstream/master`.
4. the previous step will result in conflict(s), which you should fix manually and do `git rebase --continue` to continue the rebase. (you might have to repeat this step multiple times, not in this case but in general)
5. after all the conflicts are resolved and the rebase is complete you can force push your changes, which should be conflict free

Also I see that you are using the `master` branch on your fork (`nemeott:master`). In the future I suggest you to use a feature branch like `init-musescore-evolution` instead of `master` as it will be easier to manage multiple PRs that way.
