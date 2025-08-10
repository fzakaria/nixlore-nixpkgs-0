From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl540Packages.DigestHMAC: 1.04 -> 1.05
Date: Sun, 10 Aug 2025 16:07:12 +0000
Message-ID: <432073.c3172739255@nixpkgs.nixlore.dev>
In-Reply-To: <432073@nixpkgs.nixlore.dev>
References: <432073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432073#issuecomment-3172739255
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to master, but 1721 commits from the python-updates branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the python-updates branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to python-updates
- If the changes should go to the master branch, rebase your PR onto the merge base with the master branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/master HEAD) $(git merge-base upstream/python-updates HEAD)
  git rebase --onto 641d909c4a7538f1539da9240dedb1755c907e40 00bc155a5e0a172d779284fa5511dbaec6a1e706
  git push --force-with-lease
  ```
