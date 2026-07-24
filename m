From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: label pull requests by size
Date: Fri, 24 Jul 2026 01:20:44 +0000
Message-ID: <545087.patch.58b30cb5f3d2@nixpkgs.nixlore.dev>
In-Reply-To: <545087@nixpkgs.nixlore.dev>
References: <545087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545087/commits/58b30cb5f3d20990c6a362c70dd7e55d2991d221
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pull request size does not _always_ determine review effort, but it
often does. Add labels to help reviewers estimate time and effort
required to assess a contribution.

Labels are: `7.size: {XS,S,M,L,XL}`. Classifier considers both lines
changed (deleted + added) and the number of files touched.

Assisted-by: Codex gpt-5.6-sol xhigh
---
 ci/github-script/bot.js     | 11 +++++++++
 ci/github-script/pr-size.js | 45 +++++++++++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+)
 create mode 100644 ci/github-script/pr-size.js

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 684e3e33179a..5e3a38ef7f6c 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -6,6 +6,7 @@ module.exports = async ({ github, context, core, dry }) => {
   const { classify } = require('../supportedBranches.js')
   const { handleMerge } = require('./merge.js')
   const { handleReviewers } = require('./reviewers.js')
+  const { PR_SIZE_LABELS, classifyPullRequestSize } = require('./pr-size.js')
 
   const artifactClient = new DefaultArtifactClient()
 
@@ -283,6 +284,13 @@ module.exports = async ({ github, context, core, dry }) => {
     const merge_commit_sha_valid =
       Date.now() - new Date(pull_request.created_at) > 3 * 60 * 1000
 
+    const sizeLabel = classifyPullRequestSize({
+      additions: pull_request.additions,
+      deletions: pull_request.deletions,
+      changedFiles: pull_request.changed_files,
+    })
+    log('size', sizeLabel)
+
     const prLabels = {
       // We intentionally don't use the mergeable or mergeable_state attributes.
       // Those have an intermediate state while the test merge commit is created.
@@ -298,6 +306,9 @@ module.exports = async ({ github, context, core, dry }) => {
       '2.status: merge conflict':
         merge_commit_sha_valid && !pull_request.merge_commit_sha,
       '2.status: merge-bot eligible': merge_bot_eligible,
+      ...Object.fromEntries(
+        PR_SIZE_LABELS.map((label) => [label, label === sizeLabel]),
+      ),
       '12.approvals: 1': approvals.size === 1,
       '12.approvals: 2': approvals.size === 2,
       '12.approvals: 3+': approvals.size >= 3,
diff --git a/ci/github-script/pr-size.js b/ci/github-script/pr-size.js
new file mode 100644
index 000000000000..11f5c4a91ddd
--- /dev/null
+++ b/ci/github-script/pr-size.js
@@ -0,0 +1,45 @@
+const PR_SIZE_THRESHOLDS = [
+  {
+    label: '7.size: XS',
+    maxChangedLines: 10,
+    maxChangedFiles: 1,
+  },
+  {
+    label: '7.size: S',
+    maxChangedLines: 50,
+    maxChangedFiles: 3,
+  },
+  {
+    label: '7.size: M',
+    maxChangedLines: 200,
+    maxChangedFiles: 10,
+  },
+  {
+    label: '7.size: L',
+    maxChangedLines: 1000,
+    maxChangedFiles: 50,
+  },
+  {
+    label: '7.size: XL',
+    maxChangedLines: Infinity,
+    maxChangedFiles: Infinity,
+  },
+]
+
+const PR_SIZE_LABELS = PR_SIZE_THRESHOLDS.map(({ label }) => label)
+
+function classifyPullRequestSize({ additions, deletions, changedFiles }) {
+  // GitHub reports a modified line as both an addition and a deletion.
+  const changedLines = additions + deletions
+
+  // A PR belongs to the first tier whose line and file limits both contain it.
+  return PR_SIZE_THRESHOLDS.find(
+    ({ maxChangedLines, maxChangedFiles }) =>
+      changedLines <= maxChangedLines && changedFiles <= maxChangedFiles,
+  ).label
+}
+
+module.exports = {
+  PR_SIZE_LABELS,
+  classifyPullRequestSize,
+}
