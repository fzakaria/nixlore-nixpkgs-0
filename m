From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] colorfuldarkglobal6-kde: Porting plasma theme
Date: Sat, 28 Feb 2026 14:38:43 +0000
Message-ID: <495166.c3977251289@nixpkgs.nixlore.dev>
In-Reply-To: <495166@nixpkgs.nixlore.dev>
References: <495166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495166#issuecomment-3977251289
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is why it's very helpful to make PRs on branches other than master :) There's two ways to solve it, if it had been only a few commits in between, you could fix it with git rebase pretty easily, but if you aren't terribly comfortable with git it is going to be really tricky. This is what I would recommend, just for the sake of making this straightforward:
> 
> * Copy the package file to somewhere else on your computer, outside of the git repo, you don't want to lose it
> * back in the repo, run `git remote add upstream https://github.com/NixOS/nixpkgs.git` (this adds a reference to the unmodified nixpkgs to the things your git can reference)
> * `git reset --hard upstream/master` (git reset --hard is typically not ideal, but it's good enough here: basically you are reverting your master to be the same as the upstream nixpkgs one) **this is why we need to move your changes out of the repo, without doing that you will just lose them**
> * `git push origin master --force` (push the clean version)
> * `git switch -c colorfuldarkglobal6-kde` (always work on a separate branch!!)
> * move your changes back into the repo, and commit them again
> 
> you'll have to recreate this PR, I'll come help you again and finish the review, feel free to ask for help here again after the git reset auto-closes it if you're having issues remaking the PR on a new branch
> 
> your commits should be:
> 
> * maintainers: add liamthexpl0rer
> * colorfuldarkglobal6-kde: init at 0-unstable-2026-01-29 (when there isn't a specific number, you use the commit date)
> 
> after that, if you do need to rebase, it will be much easier because you won't have to untangle existing commits from your own.
> 
> Sorry for the wall of text!

Done! Thanks for your help. After running the `git reset`-command this PR was closed. I have now opened a new one (#495221).
