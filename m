From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] github-script: fix bugs caught by TypeScript
Date: Tue, 11 Nov 2025 10:12:18 +0000
Message-ID: <460627.patch.4b1911c6198e@nixpkgs.nixlore.dev>
In-Reply-To: <460627@nixpkgs.nixlore.dev>
References: <460627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460627/commits/4b1911c6198e24695052a63d21bbe2d33f3774cd
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix several bugs identified by TypeScript type checking:

bot.js:

- Add missing workflowRunId to artifact download calls (required by API)
- Fix getTeamMembers() to return Promise in all code paths
- Use .getTime() for Date arithmetic to be explicit
- Handle timeline event union types safely with type assertion

commit.js:

- Add 'const' to for loop variable declaration
- Add missing 'core' parameter to dismissReviews() call
- Handle optional commit author fields with nullish coalescing
- Use type assertions for union type destructuring

- merge.js: Fix return type to be string[] instead of string
- reviewers.js: Refactor Array.from() with Set for better clarity
- withRateLimit.js: Add @ts-expect-error for Bottleneck constructor
- supportedBranches.js: Replace deprecated module.parent with require.main
---
 ci/github-script/bot.js           | 66 ++++++++++++++++++++++++++-----
 ci/github-script/commits.js       | 26 +++++++-----
 ci/github-script/merge.js         |  2 +-
 ci/github-script/reviewers.js     |  6 ++-
 ci/github-script/withRateLimit.js |  2 +
 ci/supportedBranches.js           |  2 +-
 6 files changed, 83 insertions(+), 21 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 65db03ffaee5..7211301dcf20 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -1,3 +1,39 @@
+/**
+ * Artifact returned by GitHub REST API (includes digest field missing from Octokit types)
+ * @typedef {Object} GitHubArtifact
+ * @property {number} id - Artifact ID
+ * @property {string} node_id - Node ID
+ * @property {string} name - Artifact name
+ * @property {number} size_in_bytes - Size in bytes
+ * @property {string} url - API URL
+ * @property {string} archive_download_url - Download URL
+ * @property {boolean} expired - Whether artifact has expired
+ * @property {string} created_at - Creation timestamp
+ * @property {string} expires_at - Expiration timestamp
+ * @property {string} updated_at - Last update timestamp
+ * @property {string} [digest] - SHA-256 digest (format: "sha256:hash")
+ */
+
+/**
+ * @typedef {Object} BotContext
+ * @property {any} github - GitHub API client
+ * @property {any} context - GitHub Actions context
+ * @property {any} core - GitHub Actions core utilities
+ * @property {boolean} dry - Whether to run in dry-run mode
+ */
+
+/**
+ * @typedef {Object} ItemContext
+ * @property {any} item - Issue or pull request object
+ * @property {Object} stats - Statistics object
+ * @property {any[]} [events] - Timeline events
+ */
+
+/**
+ * Main bot script to handle labeling, merge requests, and reviewer assignments
+ * @param {BotContext} params - Bot context parameters
+ * @returns {Promise<void>}
+ */
 module.exports = async ({ github, context, core, dry }) => {
   const path = require('node:path')
   const { DefaultArtifactClient } = require('@actions/artifact')
@@ -39,6 +75,7 @@ module.exports = async ({ github, context, core, dry }) => {
       ).data.workflow_runs[0]
       if (!run) continue
 
+      /** @type {GitHubArtifact} */
       const artifact = (
         await github.rest.actions.listWorkflowRunArtifacts({
           ...context.repo,
@@ -53,6 +90,7 @@ module.exports = async ({ github, context, core, dry }) => {
           repositoryName: context.repo.repo,
           repositoryOwner: context.repo.owner,
           token: core.getInput('github-token'),
+          workflowRunId: run.id,
         },
         path: path.resolve(path.join('branches', branch)),
         expectedHash: artifact.digest,
@@ -106,7 +144,7 @@ module.exports = async ({ github, context, core, dry }) => {
       // permissions to access the members endpoint below. Thus, we're pretending to have
       // no members. This is OK; because this is only for the Test workflow, not for
       // real use.
-      return []
+      return Promise.resolve([])
     }
 
     if (!members[team_slug]) {
@@ -237,7 +275,7 @@ module.exports = async ({ github, context, core, dry }) => {
     // This is intentionally less than the time that Eval takes, so that the label job
     // running after Eval can indeed label the PR as conflicted if that is the case.
     const merge_commit_sha_valid =
-      Date.now() - new Date(pull_request.created_at) > 3 * 60 * 1000
+      Date.now() - new Date(pull_request.created_at).getTime() > 3 * 60 * 1000
 
     const prLabels = {
       // We intentionally don't use the mergeable or mergeable_state attributes.
@@ -309,6 +347,7 @@ module.exports = async ({ github, context, core, dry }) => {
       })
     }
 
+    /** @type {GitHubArtifact} */
     const artifact =
       run_id &&
       (
@@ -335,6 +374,7 @@ module.exports = async ({ github, context, core, dry }) => {
           repositoryName: context.repo.repo,
           repositoryOwner: context.repo.owner,
           token: core.getInput('github-token'),
+          workflowRunId: run_id,
         },
         path: path.resolve(pull_number.toString()),
         expectedHash: artifact.digest,
@@ -524,14 +564,20 @@ module.exports = async ({ github, context, core, dry }) => {
               'unmarked_as_duplicate',
             ].includes(event),
           )
-          .map(
-            ({ created_at, updated_at, committer, submitted_at }) =>
-              new Date(
-                updated_at ?? created_at ?? submitted_at ?? committer.date,
-              ),
-          )
+          .map((event) => {
+            // Timeline events are a union type; we access properties that may not exist on all types
+            // Safe because of fallback chain ending in 0
+            const anyEvent = /** @type {any} */ (event)
+            return new Date(
+              anyEvent.updated_at ??
+                anyEvent.created_at ??
+                anyEvent.submitted_at ??
+                anyEvent.committer?.date ??
+                0,
+            )
+          })
           // Reverse sort by date value. The default sort() sorts by string representation, which is bad for dates.
-          .sort((a, b) => b - a)
+          .sort((a, b) => b.getTime() - a.getTime())
           .at(0) ?? item.created_at,
       )
       log('latest_event_at', latest_event_at.toISOString())
@@ -635,6 +681,7 @@ module.exports = async ({ github, context, core, dry }) => {
       if (lastRun) {
         // The cursor to iterate through the full list of issues and pull requests
         // is passed between jobs as an artifact.
+        /** @type {GitHubArtifact} */
         const artifact = (
           await github.rest.actions.listWorkflowRunArtifacts({
             ...context.repo,
@@ -654,6 +701,7 @@ module.exports = async ({ github, context, core, dry }) => {
                 repositoryName: context.repo.repo,
                 repositoryOwner: context.repo.owner,
                 token: core.getInput('github-token'),
+                workflowRunId: lastRun.id,
               },
               expectedHash: artifact.digest,
             },
diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index 29f23ef2f899..6b57944547d8 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -18,9 +18,9 @@
  * @property {Object} commit - Commit details
  * @property {string} commit.message - Commit message
  * @property {Object} commit.author - Commit author
- * @property {string} commit.author.name - Author name
- * @property {string} commit.author.email - Author email
- * @property {string} commit.author.date - Author date
+ * @property {string} [commit.author.name] - Author name (optional in API)
+ * @property {string} [commit.author.email] - Author email (optional in API)
+ * @property {string} [commit.author.date] - Author date (optional in API)
  */
 
 /**
@@ -231,10 +231,16 @@ module.exports = async ({ github, context, core, dry, cherryPicks }) => {
     )
 
     // Log all results without truncation, with better highlighting and all whitespace changes to the job log.
-    results.forEach(({ sha, commit, severity, message, colored_diff }) => {
+    results.forEach((result) => {
+      const { sha, commit, severity, message } = result
+      const colored_diff = /** @type {DiffResult} */ (result).colored_diff
       core.startGroup(`Commit ${sha}`)
-      core.info(`Author: ${commit.author.name} ${commit.author.email}`)
-      core.info(`Date: ${new Date(commit.author.date)}`)
+      core.info(
+        `Author: ${commit.author?.name ?? 'unknown'} ${commit.author?.email ?? 'unknown'}`,
+      )
+      core.info(
+        `Date: ${commit.author?.date ? new Date(commit.author.date) : 'unknown'}`,
+      )
       switch (severity) {
         case 'error':
           core.error(message)
@@ -254,7 +260,7 @@ module.exports = async ({ github, context, core, dry, cherryPicks }) => {
     // An empty results array will always trigger this condition, which is helpful
     // to clean up reviews created by the prepare step when on the wrong branch.
     if (results.every(({ severity }) => severity === 'info')) {
-      await dismissReviews({ github, context, dry })
+      await dismissReviews({ github, context, core, dry })
       return
     }
 
@@ -316,7 +322,9 @@ module.exports = async ({ github, context, core, dry, cherryPicks }) => {
       true,
     )
 
-    results.forEach(({ severity, message, diff }) => {
+    results.forEach((result) => {
+      const { severity, message } = result
+      const diff = /** @type {DiffResult} */ (result).diff
       if (severity === 'info') return
 
       // The docs for markdown alerts only show examples with markdown blockquote syntax, like this:
@@ -346,7 +354,7 @@ module.exports = async ({ github, context, core, dry, cherryPicks }) => {
         // that's too long. We think this is unlikely to happen, and so don't deal with it explicitly.
         const truncated = []
         let total_length = 0
-        for (line of diff) {
+        for (const line of diff) {
           total_length += line.length
           if (total_length > 10000) {
             truncated.push('', '[...truncated...]')
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 67a7808b62b0..8d195b7e4d0e 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -237,7 +237,7 @@ async function handleMerge({
   async function merge() {
     if (dry) {
       core.info(`Merging #${pull_number}... (dry)`)
-      return 'Merge completed (dry)'
+      return ['Merge completed (dry)']
     }
 
     // Using GraphQL mutations instead of the REST /merge endpoint, because the latter
diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
index 60b1675c86fd..71e69f0045c4 100644
--- a/ci/github-script/reviewers.js
+++ b/ci/github-script/reviewers.js
@@ -83,7 +83,11 @@ async function handleReviewers({
   log('reviewers - teams', Array.from(teams).join(', '))
 
   const team_members = new Set(
-    (await Promise.all(Array.from(teams, getTeamMembers)))
+    (
+      await Promise.all(
+        Array.from(teams).map((team_slug) => getTeamMembers(team_slug)),
+      )
+    )
       .flat(1)
       .map(({ login }) => login),
   )
diff --git a/ci/github-script/withRateLimit.js b/ci/github-script/withRateLimit.js
index 9bcde8ee68b8..3a2786cb3c7c 100644
--- a/ci/github-script/withRateLimit.js
+++ b/ci/github-script/withRateLimit.js
@@ -43,6 +43,7 @@ module.exports = async ({ github, core, maxConcurrent = 1 }, callback) => {
   // Rate-Limiting and Throttling, see for details:
   //   https://github.com/octokit/octokit.js/issues/1069#throttling
   //   https://docs.github.com/en/rest/using-the-rest-api/best-practices-for-using-the-rest-api
+  // @ts-expect-error - Bottleneck module export doesn't show constructor in types
   const allLimits = new Bottleneck({
     // Avoid concurrent requests
     maxConcurrent,
@@ -50,6 +51,7 @@ module.exports = async ({ github, core, maxConcurrent = 1 }, callback) => {
     reservoir: 0,
   })
   // Pause between mutative requests
+  // @ts-expect-error - Bottleneck module export doesn't show constructor in types
   const writeLimits = new Bottleneck({ minTime: 1000 }).chain(allLimits)
   github.hook.wrap('request', async (request, options) => {
     // Requests to a different host do not count against the rate limit.
diff --git a/ci/supportedBranches.js b/ci/supportedBranches.js
index 003b437613f7..69f30b6d549d 100755
--- a/ci/supportedBranches.js
+++ b/ci/supportedBranches.js
@@ -47,7 +47,7 @@ function classify(branch) {
 module.exports = { classify }
 
 // If called directly via CLI, runs the following tests:
-if (!module.parent) {
+if (require.main === module) {
   console.log('split(branch)')
   function testSplit(branch) {
     console.log(branch, split(branch))
