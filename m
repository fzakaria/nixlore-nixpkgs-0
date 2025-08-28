From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask: 3.1.1 -> 3.1.2
Date: Thu, 28 Aug 2025 21:12:02 +0000
Message-ID: <436332.c3234952051@nixpkgs.nixlore.dev>
In-Reply-To: <436332@nixpkgs.nixlore.dev>
References: <436332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436332#issuecomment-3234952051
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to python-updates, but 7219 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the python-updates branch, rebase your PR onto the merge base with the python-updates branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 00bc155a5e0a172d779284fa5511dbaec6a1e706 73347dcecffada777f109886943fd3218266dde5
  git push --force-with-lease
  ```
