From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setproctitle: 1.3.6 -> 1.3.7
Date: Sat, 20 Sep 2025 19:06:50 +0000
Message-ID: <444736.c3315179291@nixpkgs.nixlore.dev>
In-Reply-To: <444736@nixpkgs.nixlore.dev>
References: <444736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444736#issuecomment-3315179291
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to python-updates, but 20662 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the python-updates branch, rebase your PR onto the merge base with the python-updates branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/python-updates HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto 00bc155a5e0a172d779284fa5511dbaec6a1e706 319145a716f6547ff9cce8ddb32568726b24427b
  git push --force-with-lease
  ```
