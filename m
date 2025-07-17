From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-listenbrainz: init 0.3.0
Date: Thu, 17 Jul 2025 05:13:54 +0000
Message-ID: <425939.c3082547220@nixpkgs.nixlore.dev>
In-Reply-To: <425939@nixpkgs.nixlore.dev>
References: <425939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425939#issuecomment-3082547220
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm pretty sure I need to put my 7 commits in one commit but I have no idea how to do that

```sh
$ git branch master
# or `git switch master`
# also don't use master for your personal commits,
#   create a branch instead
$ git rebase -i HEAD~7
# means "interactively rebase 7 latest commits"
# and, when your editor opens, change `pick` to `fixup`
#   everywhere but the first one (they are listed
#   in the order opposite of that in `git log`)
```

And also maintainer addition should be a separate commit (within this PR, not a new PR!), preceding the new content (see the linked docs at the end of the checklist).

Ah, and also don't merge branches inside a PR, they must remain linear. Rebase instead (and that's why you need a separate branch for your edits).

And rename the PR and the resulting commits according to the conventions (in the same docs).
