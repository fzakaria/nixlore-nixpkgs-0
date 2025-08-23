From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Sat, 23 Aug 2025 10:24:56 +0000
Message-ID: <435596.c3216681313@nixpkgs.nixlore.dev>
In-Reply-To: <435596@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#issuecomment-3216681313
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something doesn't work well, yet: That's PRs for staging/haskell-updates.

Example: #429810 

Doing this locally: `./run prepare NixOS nixpkgs 429810`, I get:

````
This PR is for NixOS unstable.
The base branches for this PR are:
github: staging
candidates: haskell-updates
best candidate: haskell-updates
no pending review found
The PR's base branch is set to `staging`, but 136 commits from the `haskell-updates` branch are included. Make sure you know the [right base branch for your changes](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#branch-conventions), then:
- If the changes should go to the `haskell-updates` branch, [change the base branch](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/changing-the-base-branch-of-a-pull-request).
- If the changes should go to the `staging` branch, rebase your PR onto the correct merge-base:
  ```bash
  # git rebase --onto $(git merge-base upstream/staging HEAD) $(git merge-base upstream/haskell-updates HEAD)
  git rebase --onto ce24ba99aa6bd01007c0eb16a2f8140b2fa69b3a 699736ec2896277f6532e1e3e961adb968f613a0
  git push --force-with-lease
  ```

Error: The PR contains commits from a different base.
````

Surprise... the `haskell-updates` branch includes commits from ... `haskell-updates`, so `haskell-updates` itself would be a better target :D
