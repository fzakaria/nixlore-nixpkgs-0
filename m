From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Thu, 25 Sep 2025 13:29:29 +0000
Message-ID: <444225.c3334061710@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3334061710
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @onnimonni: Great you got all the right changes incorporated. However, we'd need to fix the commit messages and history to match the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) which would be approximately like those on https://github.com/NixOS/nixpkgs/pull/445695 (after having amended the final commit to incorporate @sikmir's comment). You can either do so via interactive rebasing of this branch

> Can I somehow give you edit access to this PR?
> _Originally posted by @onnimonni in https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3332624434_

or I can help you do it if you give me write access to your nixpkgs fork in the github collaborator settings. You could likely accomplish the same that I would do from your local copy of your nixpkgs fork like (`[...]` strictly optional AND assuming your fork remote is named `origin`):
```sh
[git remote -v] # <- check onnimonni fork remote is named origin
[git branch backup-update-duckdb-1.4 update-duckdb-1.4]
git checkout update-duckdb-1.4
git remote add cameronraysmith https://github.com/cameronraysmith/nixpkgs.git
git fetch cameronraysmith duckdb-132-140
[git reflog update-duckdb-1.4]
git reset --hard cameronraysmith/duckdb-132-140
[git reflog update-duckdb-1.4]
[git log] # <- confirm changes look sensible
git push --force-with-lease origin update-duckdb-1.4 # or replace `origin` with correct remote name of your fork
# of course you can delete backup-update-duckdb-1.4 if you created it
# but you would still be able to reset to the prior HEAD hash using
# the reflog even if you do not, which is why it's optional
```
If you're comfortable with it, that would be the quickest and simplest approach.
We have a backup copy of the changes (and, aside from the reflog, you will have a local one too if you execute the branch backup step) so this will not risk losing information.
