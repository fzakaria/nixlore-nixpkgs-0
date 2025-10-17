From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update asfp dependences
Date: Fri, 17 Oct 2025 04:25:09 +0000
Message-ID: <440630.c3413824801@nixpkgs.nixlore.dev>
In-Reply-To: <440630@nixpkgs.nixlore.dev>
References: <440630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440630#issuecomment-3413824801
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0. **PLEASE**, read the contributing docs  (see the last checklist item in #446868, for example)
1. Commit hygiene: your original branch has two commits, just rebase it onto a fresh `master`. You currently include other people's commits from some different branches. Also don't merge into a PR branch, it should remain linear. 
2. (non-blocking here, not specific to Nixpkgs, for your own convenience only) When committing to a fork to open a PR, **NEVER** commit to existing branches, they only serve for being in sync with the upstream. Instead, do:
```sh
git switch master # because most contributions go to `master`
git pull --all --prune # master should be fresh
git switch -c update/asdf # or whatever name fits more, we don't restrict these
# and do your thing here
```
But this one's for the future, not for here.

3. Rename your commits and PRs according to the conventions (they are the same for both, see more in, you guessed it, the docs). Proper naming is necessary for us, reviewers (we see what you did), and for CI (it knows what to build).

May `git rebase -i`, `git cherry-pick` (if your branch got too messy) and `git push --force-with-lease` be with you (I sure hope you're familiar with Git CLI).

Ah, and if you decide to clean up your branch with smth like `git reset --hard master`, **DO NOT** push it empty like that, Github will automatically close the PR. Do your changes and _only then_ push.
