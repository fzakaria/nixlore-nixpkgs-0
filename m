From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revert "python3Packages.google-cloud-kms: 3.4.1 -> 3.31.3" due to package switch
Date: Thu, 21 Aug 2025 21:53:13 +0000
Message-ID: <435351.c3212187158@nixpkgs.nixlore.dev>
In-Reply-To: <435351@nixpkgs.nixlore.dev>
References: <435351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435351#issuecomment-3212187158
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging-next, but 215 commits from the staging branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the staging branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to staging
- If the changes should go to the staging-next branch, rebase your PR onto the merge base with the staging-next branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-next HEAD) $(git merge-base upstream/staging HEAD)
  git rebase --onto d2134d417815f75a52af74fdb34421beda6086b3 94d2e8cc2de0d89d838aa9682131a11776a7b6b4
  git push --force-with-lease
  ```
