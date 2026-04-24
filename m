From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ci/github-script/merge: surface auto-merge blockers in the bot's checklist
Date: Fri, 24 Apr 2026 23:25:18 +0000
Message-ID: <513224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513224
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #512554. Co-authored by claude code

When the merge bot enables Auto Merge, GitHub silently waits for required checks. If they're in a permanent-failure state, Auto Merge never triggers and the bot doesn't surface why (cf. #511852).

Each commit handles one piece:

- ``gate merge bot on `no PR failures` status`` — fail the checklist on the `error`/`failure` commit status; pending/missing is tolerated so the Auto Merge fallback can still queue the PR.
- `refuse merge when a committer has requested changes` — fail the checklist if any committer's latest actionable review is `CHANGES_REQUESTED`. Uses `listReviews` so dismissed and comment-only reviews are handled naturally.
- `clarify Auto Merge follow-up tip` — replace the vague "GitHub gets stuck" tip with a note that Auto Merge waits for required CI, plus a link to GitHub's docs.
- `share reviews fetch with bot.js, drop events` — pass the reviews `bot.js` already fetches into `handleMerge`; migrate `approvals` to the same data; drop `events` from `runChecklist`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/513224
base-commit: 44080b14121e18b66a1d692a45dcc1b17185963f
