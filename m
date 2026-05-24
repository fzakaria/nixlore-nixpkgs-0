From: "Admin" <admin@plan.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/85] rebase-nixpkgs: push per-package update branches to mkg20001/nixpkgs
Date: Sun, 24 May 2026 16:40:58 +0000
Message-ID: <523674.patch.81327a994d1d@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/81327a994d1d32056a5b726135906b8f2957932b
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After each package update, cherry-pick the commit into a worktree on
upstream/master, push as <pkg>-<version> branch, and keep the worktree
for the user. Report worktree paths in the final summary.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 .claude/skills/rebase-nixpkgs/SKILL.md | 36 +++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/.claude/skills/rebase-nixpkgs/SKILL.md b/.claude/skills/rebase-nixpkgs/SKILL.md
index a9ee95cdc005..23e995521170 100644
--- a/.claude/skills/rebase-nixpkgs/SKILL.md
+++ b/.claude/skills/rebase-nixpkgs/SKILL.md
@@ -170,6 +170,39 @@ Use the raw package name from `xzar.sh` (e.g. `openclaw`, `ollama`, `nexa`). For
 
 Do **not** batch multiple package updates into a single commit — one commit per package.
 
+### 4.9 Push update to a per-package branch
+
+After committing a package update, push the commit to a dedicated branch on the `mkg20001/nixpkgs` fork so it can be used for upstream PRs or independent testing.
+
+1. Record the commit hash of the update you just made:
+   ```bash
+   UPDATE_COMMIT=$(git rev-parse HEAD)
+   ```
+2. Create a git worktree based on `upstream/master` (or `origin/master` if upstream doesn't exist):
+   ```bash
+   git worktree add /tmp/wt-<pkg-name> upstream/master
+   ```
+3. In the worktree, create a branch named `<pkg-name>-<new-version>` and cherry-pick the commit:
+   ```bash
+   cd /tmp/wt-<pkg-name>
+   git checkout -b <pkg-name>-<new-version>
+   git cherry-pick $UPDATE_COMMIT
+   ```
+   If the cherry-pick has conflicts, resolve them — the intent is to land the same change cleanly on top of upstream master.
+4. Push the branch:
+   ```bash
+   git push git@github.com:mkg20001/nixpkgs.git <pkg-name>-<new-version>
+   ```
+   If the branch already exists on the remote (from a previous run), force-push with `--force-with-lease`.
+5. Return to the main tree but **keep the worktree** — do **not** remove it:
+   ```bash
+   cd /root/nixpkgs
+   ```
+
+Use the raw package name and new version for the branch name (e.g. `ollama-0.21.0`, `openclaw-2026.5.0`).
+
+Skip this step for packages that were **not** updated (i.e. already at latest version).
+
 ## 5. Build every package in xzar.sh
 
 Read `xzar.sh` and extract the list of attribute names passed to `nix-build -A`. As of writing that includes:
@@ -217,6 +250,7 @@ When all packages build, summarise to the user:
 - which packages were updated to newer versions (old → new),
 - which packages were skipped for version updates and why (e.g. fork pin, already latest, update broke build),
 - which patches you had to rebase,
-- any package whose fix was non-trivial.
+- any package whose fix was non-trivial,
+- for each updated package: the worktree path (`/tmp/wt-<pkg-name>`), the branch name (`<pkg-name>-<version>`), and the remote it was pushed to (`git@github.com:mkg20001/nixpkgs`).
 
 Then stop. Pushing and running `xzar.sh` for real is the user's call.
