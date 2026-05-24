From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/85] rebase-nixpkgs: set commit author on cherry-picked per-package branches
Date: Sun, 24 May 2026 16:40:59 +0000
Message-ID: <523674.patch.2de095860511@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/2de095860511f2017bd312f15b0de9f907311f1e
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 .claude/skills/rebase-nixpkgs/SKILL.md | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/.claude/skills/rebase-nixpkgs/SKILL.md b/.claude/skills/rebase-nixpkgs/SKILL.md
index 23e995521170..7be333b1e4a8 100644
--- a/.claude/skills/rebase-nixpkgs/SKILL.md
+++ b/.claude/skills/rebase-nixpkgs/SKILL.md
@@ -189,12 +189,16 @@ After committing a package update, push the commit to a dedicated branch on the
    git cherry-pick $UPDATE_COMMIT
    ```
    If the cherry-pick has conflicts, resolve them — the intent is to land the same change cleanly on top of upstream master.
-4. Push the branch:
+4. Amend the cherry-picked commit to set the correct author:
+   ```bash
+   git commit --amend --author="Maciej Krüger <mkg20001@gmail.com>" --no-edit
+   ```
+5. Push the branch:
    ```bash
    git push git@github.com:mkg20001/nixpkgs.git <pkg-name>-<new-version>
    ```
    If the branch already exists on the remote (from a previous run), force-push with `--force-with-lease`.
-5. Return to the main tree but **keep the worktree** — do **not** remove it:
+6. Return to the main tree but **keep the worktree** — do **not** remove it:
    ```bash
    cd /root/nixpkgs
    ```
