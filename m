From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tutanota-desktop: 277.250414.1 -> 301.250806.1, adopt by s0ssh
Date: Wed, 13 Aug 2025 19:23:46 +0000
Message-ID: <432112.c3185235014@nixpkgs.nixlore.dev>
In-Reply-To: <432112@nixpkgs.nixlore.dev>
References: <432112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432112#issuecomment-3185235014
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to release-25.05, but 40185 commits from the haskell-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the haskell-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to haskell-updates
- If the changes should go to the release-25.05 branch, rebase your PR onto the merge base with the release-25.05 branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/release-25.05 HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto b965e4c283060415956ccd39eee4ca34a6a56cf8 65742b9d5638798fdc59060801e2d8446dbadce0
  git push --force-with-lease
  ```
