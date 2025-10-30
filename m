From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: 1.7.38 -> 2.0.64
Date: Thu, 30 Oct 2025 21:15:48 +0000
Message-ID: <456882.c3470276683@nixpkgs.nixlore.dev>
In-Reply-To: <456882@nixpkgs.nixlore.dev>
References: <456882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456882#issuecomment-3470276683
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to add that this is my first PR to nixpkgs. I'm very excited but a little nervous. Thank you guys for helping me out

Welcome to the club.

See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

especially https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions

> Synced branch to master for no reason then added meta tag to mark aarch64 as broken <3

You can't have a merge commit in the branch you want merged in, from your branch you should instead use
```
git fetch upstream
git rebase upstream/master
```
Also, "fix: code-cursor mark aarch64 as broken" is the wrong style of commit message for Nixpkgs, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions although it should be squashed with the update commit anyway.

Basically the commits on your branch for each PR need to be perfectly neat and tidy, I use `git rebase --interactive`, `git commit --fixup=<commit-hash>`, `git rebase --interactive --autosquash master`, and `git push --force`.
