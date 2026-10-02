From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] .github: Bump actions/checkout from 6.0.3 to 7.0.1
Date: Fri, 02 Oct 2026 13:24:08 +0000
Message-ID: <533268.r5392301004@nixpkgs.nixlore.dev>
In-Reply-To: <533268@nixpkgs.nixlore.dev>
References: <533268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533268#pullrequestreview-5392301004
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I rebased this onto master, folded in the 7.0.1 bumps (#547719, #569410), and added `allow-unsafe-pr-checkout: true` to the two checkouts v7 actually rejects. 

To check it against a real fork PR, the thing I didn't do earlier, I used `philiptaron/nixpkgs` as the base repo and opened PRs from a second account's fork:

| | v7.0.1 bumps only (the #545205 state) | this PR |
|---|---|---|
| `backport.yml`, merged fork PR | ❌ [Refusing to check out fork pull request code](https://github.com/philiptaron/nixpkgs/actions/runs/37011704186/job/110852732084) | ✅ [backport created](https://github.com/philiptaron/nixpkgs/actions/runs/37011964571/job/110853592983) (philiptaron/nixpkgs#7) |
| `eval.yml` `versions`, fork PR touching `ci/pinned.json` with a merge conflict | ❌ [Refusing](https://github.com/philiptaron/nixpkgs/actions/runs/37011141378/job/110851632266) | ✅ [success](https://github.com/philiptaron/nixpkgs/actions/runs/37011954469/job/110853692415) |

By workflow:

- **`backport.yml`**: opted in. It checks out `pull_request.head.sha`, which is always in the event payload, so v7 rejects every backport of a fork PR. The job never runs the PR's code; it only cherry-picks with git.
- **`eval.yml`, `versions` job**: opted in. It checks out `inputs.mergedSha` to read `ci/pinned.json`. v7 rejects this only when the PR has a merge conflict, because `prepare.js` then falls back to `head.sha`. Otherwise the merge commit SHA it gets from the API doesn't match the one in the payload. The checkout is sparse (just `ci/pinned.json`), keeps no credentials, and the file is read as data by `trusted/ci/supportedVersions.nix`.
- **`.github/actions/checkout`** (used by `lint.yml`, `check.yml`, `eval.yml` and `build.yml`): no change needed. Its own checkout is the default self-checkout, which v7.0.1 skips, and the untrusted commits are fetched with plain `git fetch`, which the guard never sees. Every job using it passed in the fork test.
- **Everything else** (`bot.yml`, `comment.yml`, `merge-group.yml`, `periodic-merge.yml`, `pull-request-target.yml`, `review.yml`, `teams.yml`, `test.yml`, and the direct checkouts in `check.yml` and `lint.yml`): no change needed. These are default checkouts with no `ref:`, so v7 skips the guard.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
