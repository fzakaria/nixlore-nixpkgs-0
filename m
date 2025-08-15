From: "nix-owners" <nix-owners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.05] postgresql: CVE-2025-8714 + CVE-2025-8715
Date: Fri, 15 Aug 2025 06:29:47 +0000
Message-ID: <433908.c3190759076@nixpkgs.nixlore.dev>
In-Reply-To: <433908@nixpkgs.nixlore.dev>
References: <433908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433908#issuecomment-3190759076
X-GitHub-Login: nix-owners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR's base branch is set to staging-25.05, but 4 commits from the release-25.05 branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the release-25.05 branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request) to release-25.05
- If the changes should go to the staging-25.05 branch, rebase your PR onto the merge base with the staging-25.05 branch:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging-25.05 HEAD) $(git merge-base upstream/release-25.05 HEAD)
  git rebase --onto 3634657dc244b3e4868a9b37b7243ea33aa786ec 0dea88a4e21f1e2db23ec4dcff906e1aa1d8eb90
  git push --force-with-lease
  ```
