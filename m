From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brltty: add polkit support
Date: Sun, 01 Nov 2026 17:16:34 +0000
Message-ID: <544333.r5729308515@nixpkgs.nixlore.dev>
In-Reply-To: <544333@nixpkgs.nixlore.dev>
References: <544333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544333#pullrequestreview-5729308515
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* [Incorrect, dismissed.] ~`nixos-staging` is not meant to be a target branch for a PR.~
  ~The same rules apply to all other all `nixos-*` and `nixpkgs-*` branches.~
  * ~For usual PRs like this one, target the `master` branch.~
  * ~For PRs with mass-rebuild changes (changes rebuilding more than 500 packages can be considered mass rebuilds), target the `staging` branch.~
  * ~For PRs fixing staging changes regressions, target the `staging-next` branch.~
  * ~For backporting PRs, target the corresponding `release-*` or `staging-*` branch suffixed with the right version.~

  ~For detail, please visit ["Flow of merged pull requests" chapter](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#flow-of-merged-pull-requests) and the ["Changes causing mass rebuilds" section](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds) of the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) documentation.~
* [No longer needed.] To switch target, please first rebase your feature branch onto the merge base of the upstrea's `master` and `staging` branch, and then force-pushing the feature branch to your fork.
  For example, if the Nixpkgs remote is named `origin`, and your fork named `fork`, the following commit does this change:
  ```sh
  git switch brltty-polkit
  git rebase --onto "$(git merge-base origin/master orrigin/staging)" HEAD~1
  git push -f fork
  ```
  If you use other remote name, replace them with the correct name (e.g., `upstream` and `origin` instead of `origin` and `fork`).
  Afterward, visit this PR's GitHub page, navigate to the "Edit title" button and press `Enter`.
  It will land you on an edit box to edit the title, but we need to navigate forward all the way to the "staging-nixos branch" collapsed button.
  Activate the collapsed button with `Enter`, and the focus will land on the "Filter branch" input box. Type `master` and navigate forward, and the focus will land on "`master` (default)" button (option). Press `Enter` to select it.
  As a committer, I can do it for you if you would like me to.
* @pcressant If you think a PR is ready to be merged, please formally approve it by navigating to this PR's "Files changed" tab (announced as a link), press `Enter`, and then navigate to the "Submit review" button, press `Enter`, and navigate forward.
  In the edit box announced as "Markdown value, entry", write your review and navigate forward.
  After passing the "Paste, drop, or click to add files" button, the focus will land on a group of radio buttons, which includes "Comment", "Approve", and "Request changes".
  Press `Up` or `Down` to navigate across them and their description.
  (The navigation here is quite surprising when Orca is on, as the focus might land on the description of a radio button, and a second arrow key moves it to the next radio button. Press `Enter` when it announces the expected radio button.)
  Select "Approve" if you would like to approve formally.
  For this review, I selected "Request changes".

Thank you for making Nixpkgs more accessible, and sorry that you have to wait for so long.
Prolonged waiting has become the major bottleneck of Nixpkgs contribution.
I personally hope that future policy making could improve this.
