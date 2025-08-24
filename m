From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Sun, 24 Aug 2025 16:08:55 +0000
Message-ID: <435596.c3218210812@nixpkgs.nixlore.dev>
In-Reply-To: <435596@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#issuecomment-3218210812
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this against a wide variety of different PRs now, targeting different branches etc. - one more thing that doesn't work, yet: A PR targeting `r-updates`, currently results in:

````
The PR's base branch is set to `r-updates`, but -22 commits from the `master` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `master` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `r-updates` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/r-updates HEAD) $(git merge-base upstream/master HEAD)
  git rebase --onto 06f1f61845fbba5f37167c392fba79a65614c53e 626516d1eb4a0acea3eae889f40c7ae6a8445a6b
  git push --force-with-lease
  ```
````

That's minus 22 commits, interesting :D

The solution to this is to always include the current target branch in the set of branches to check as well. Once I do that, the script will return `r-updates` as the best match as expected.

Tested again against all these different branches - this seems to work well now.
