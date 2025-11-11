From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] github-script: add JSDoc type annotations
Date: Tue, 11 Nov 2025 10:12:16 +0000
Message-ID: <460627.patch.8b7c66c8a8b7@nixpkgs.nixlore.dev>
In-Reply-To: <460627@nixpkgs.nixlore.dev>
References: <460627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460627/commits/8b7c66c8a8b77632d58f053081f9e61503a46922
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add comprehensive JSDoc type hints to all JavaScript files for better
code documentation and type checking. This includes:
- Type definitions for function parameters and return values
- Documentation for complex objects and interfaces
- Inline type annotations for variables

This enables TypeScript to type-check the JavaScript codebase.
---
 ci/github-script/commits.js       | 56 ++++++++++++++++++++++
 ci/github-script/get-teams.js     | 54 +++++++++++++++++++++-
 ci/github-script/merge.js         | 77 +++++++++++++++++++++++++++++--
 ci/github-script/prepare.js       | 36 +++++++++++++++
 ci/github-script/reviewers.js     | 20 ++++++++
 ci/github-script/reviews.js       | 19 ++++++++
 ci/github-script/withRateLimit.js | 32 +++++++++++++
 7 files changed, 289 insertions(+), 5 deletions(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index 241bc95ee1b5..b16b891544e9 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -1,3 +1,49 @@
+/**
+ * @typedef {Object} CommitsContext
+ * @property {any} github - GitHub API client
+ * @property {any} context - GitHub Actions context
+ * @property {any} core - GitHub Actions core utilities
+ * @property {boolean} dry - Whether to run in dry-run mode
+ * @property {boolean} cherryPicks - Whether to check cherry-picks
+ */
+
+/**
+ * @typedef {Object} Commit
+ * @property {string} sha - Commit SHA
+ * @property {Object} commit - Commit details
+ * @property {string} commit.message - Commit message
+ * @property {Object} commit.author - Commit author
+ * @property {string} commit.author.name - Author name
+ * @property {string} commit.author.email - Author email
+ * @property {string} commit.author.date - Author date
+ */
+
+/**
+ * @typedef {Object} ExtractResult
+ * @property {string} sha - Commit SHA
+ * @property {Object} commit - Commit details
+ * @property {string} [severity] - Severity level (error, warning, info, important)
+ * @property {string} [message] - Result message
+ * @property {string} [type] - Result type
+ * @property {string} [original_sha] - Original commit SHA for cherry-picks
+ */
+
+/**
+ * @typedef {Object} DiffResult
+ * @property {string} sha - Commit SHA
+ * @property {Object} commit - Commit details
+ * @property {string} [severity] - Severity level
+ * @property {string} message - Result message
+ * @property {string[]} [diff] - Diff lines
+ * @property {string} [colored_diff] - Colored diff output
+ * @property {string} [type] - Result type
+ */
+
+/**
+ * Main script to check cherry-pick commits in a pull request
+ * @param {CommitsContext} params - Script parameters
+ * @returns {Promise<void>}
+ */
 module.exports = async ({ github, context, core, dry, cherryPicks }) => {
   const { execFileSync } = require('node:child_process')
   const { classify } = require('../supportedBranches.js')
@@ -21,6 +67,11 @@ module.exports = async ({ github, context, core, dry, cherryPicks }) => {
         '?pr=' +
         pull_number
 
+    /**
+     * Extract cherry-pick information from a commit
+     * @param {Commit} params - Commit to extract from
+     * @returns {Promise<ExtractResult>}
+     */
     async function extract({ sha, commit }) {
       const noCherryPick = Array.from(
         commit.message.matchAll(/^Not-cherry-picked-because: (.*)$/gm),
@@ -88,6 +139,11 @@ module.exports = async ({ github, context, core, dry, cherryPicks }) => {
       }
     }
 
+    /**
+     * Compare a commit with its cherry-picked original
+     * @param {ExtractResult} params - Extract result with original SHA
+     * @returns {DiffResult}
+     */
     function diff({ sha, commit, original_sha }) {
       const diff = execFileSync('git', [
         '-C',
diff --git a/ci/github-script/get-teams.js b/ci/github-script/get-teams.js
index 0a097d23eb2f..eef0ae50b932 100644
--- a/ci/github-script/get-teams.js
+++ b/ci/github-script/get-teams.js
@@ -1,19 +1,65 @@
+/** @type {RegExp[]} */
 const excludeTeams = [
   /^voters.*$/,
   /^nixpkgs-maintainers$/,
   /^nixpkgs-committers$/,
 ]
 
+/**
+ * @typedef {Object} ScriptContext
+ * @property {any} github - GitHub API client
+ * @property {any} context - GitHub Actions context
+ * @property {any} core - GitHub Actions core utilities
+ * @property {string} [outFile] - Optional output file path
+ */
+
+/**
+ * @typedef {Object} User
+ * @property {string} login - User login name
+ * @property {number} id - User ID
+ */
+
+/**
+ * @typedef {Object} Team
+ * @property {string} slug - Team slug
+ * @property {string} name - Team name
+ * @property {string} description - Team description
+ * @property {number} id - Team ID
+ */
+
+/**
+ * @typedef {Record<string, number>} UserSet - Map of user login to user ID
+ */
+
+/**
+ * @typedef {Object} TeamResult
+ * @property {string} description - Team description
+ * @property {number} id - Team ID
+ * @property {Record<string, number>} maintainers - Team maintainers
+ * @property {Record<string, number>} members - Team members
+ * @property {string} name - Team name
+ */
+
+/**
+ * Main script to fetch GitHub teams and their members
+ * @param {ScriptContext} params - Script parameters
+ * @returns {Promise<void>}
+ */
 module.exports = async ({ github, context, core, outFile }) => {
   const withRateLimit = require('./withRateLimit.js')
   const { writeFileSync } = require('node:fs')
 
   const org = context.repo.owner
 
+  /** @type {Record<string, TeamResult>} */
   const result = {}
 
   await withRateLimit({ github, core }, async () => {
-    // Turn an Array of users into an Object, mapping user.login -> user.id
+    /**
+     * Turn an Array of users into an Object, mapping user.login -> user.id
+     * @param {User[]} users - Array of users
+     * @returns {Record<string, number>} Map of user login to user ID
+     */
     function makeUserSet(users) {
       // Sort in-place and build result by mutation
       users.sort((a, b) => (a.login > b.login ? 1 : -1))
@@ -24,7 +70,11 @@ module.exports = async ({ github, context, core, outFile }) => {
       }, {})
     }
 
-    // Process a list of teams and append to the result variable
+    /**
+     * Process a list of teams and append to the result variable
+     * @param {Team[]} teams - Array of teams to process
+     * @returns {Promise<void>}
+     */
     async function processTeams(teams) {
       for (const team of teams) {
         core.notice(`Processing team ${team.slug}`)
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 14d6fd3762ab..53cb88f49bda 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -1,5 +1,43 @@
 const { classify } = require('../supportedBranches.js')
 
+/**
+ * @typedef {Object} ChecklistParams
+ * @property {Set<number>} committers - Set of committer user IDs
+ * @property {any[]} events - Timeline events for the PR
+ * @property {any[]} files - Files changed in the PR
+ * @property {any} pull_request - Pull request object
+ * @property {Function} log - Logging function
+ * @property {Record<string, number[]>} maintainers - Package maintainers map
+ * @property {any} [user] - User to check eligibility for
+ * @property {boolean} [userIsMaintainer] - Whether user is a maintainer
+ */
+
+/**
+ * @typedef {Object} ChecklistResult
+ * @property {Object} checklist - Checklist of requirements
+ * @property {Set<number>} eligible - Set of eligible user IDs
+ * @property {boolean} result - Whether all requirements are met
+ */
+
+/**
+ * @typedef {Object} MergeContext
+ * @property {any} github - GitHub API client
+ * @property {any} context - GitHub Actions context
+ * @property {any} core - GitHub Actions core utilities
+ * @property {Function} log - Logging function
+ * @property {boolean} dry - Whether to run in dry-run mode
+ * @property {any} pull_request - Pull request object
+ * @property {any[]} events - Timeline events
+ * @property {Record<string, number[]>} maintainers - Package maintainers map
+ * @property {Function} getTeamMembers - Function to get team members
+ * @property {Function} getUser - Function to get user by ID
+ */
+
+/**
+ * Run the merge eligibility checklist for a pull request
+ * @param {ChecklistParams} params - Checklist parameters
+ * @returns {ChecklistResult}
+ */
 function runChecklist({
   committers,
   events,
@@ -85,9 +123,14 @@ function runChecklist({
   }
 }
 
-// The merge command must be on a separate line and not within codeblocks or html comments.
-// Codeblocks can have any number of ` larger than 3 to open/close. We only look at code
-// blocks that are not indented, because the later regex wouldn't match those anyway.
+/**
+ * Check if a comment body contains a merge command
+ * The merge command must be on a separate line and not within codeblocks or html comments.
+ * Codeblocks can have any number of ` larger than 3 to open/close. We only look at code
+ * blocks that are not indented, because the later regex wouldn't match those anyway.
+ * @param {string|null|undefined} body - Comment body to check
+ * @returns {RegExpMatchArray|null} Match result if merge command found
+ */
 function hasMergeCommand(body) {
   return (body ?? '')
     .replace(/<!--.*?-->/gms, '')
@@ -95,6 +138,15 @@ function hasMergeCommand(body) {
     .match(/^@NixOS\/nixpkgs-merge-bot merge\s*$/m)
 }
 
+/**
+ * Handle a merge command in a comment by adding a reaction
+ * @param {Object} params - Parameters
+ * @param {any} params.github - GitHub API client
+ * @param {string} params.body - Comment body
+ * @param {string} params.node_id - Comment node ID
+ * @param {string} params.reaction - Reaction to add
+ * @returns {Promise<void>}
+ */
 async function handleMergeComment({ github, body, node_id, reaction }) {
   if (!hasMergeCommand(body)) return
 
@@ -110,6 +162,11 @@ async function handleMergeComment({ github, body, node_id, reaction }) {
   )
 }
 
+/**
+ * Handle merge requests for a pull request
+ * @param {MergeContext} params - Merge context parameters
+ * @returns {Promise<boolean>} Whether the PR is eligible for the merge bot
+ */
 async function handleMerge({
   github,
   context,
@@ -168,6 +225,10 @@ async function handleMerge({
         )),
   )
 
+  /**
+   * Merge the pull request using merge queue or auto-merge
+   * @returns {Promise<string[]>} Status messages
+   */
   async function merge() {
     if (dry) {
       core.info(`Merging #${pull_number}... (dry)`)
@@ -227,6 +288,11 @@ async function handleMerge({
   for (const comment of comments) {
     log('comment', comment.node_id)
 
+    /**
+     * Add a reaction to a comment
+     * @param {string} reaction - Reaction type
+     * @returns {Promise<void>}
+     */
     async function react(reaction) {
       if (dry) {
         core.info(`Reaction ${reaction} on ${comment.node_id} (dry)`)
@@ -241,6 +307,11 @@ async function handleMerge({
       })
     }
 
+    /**
+     * Check if a user is a maintainer
+     * @param {string} username - GitHub username
+     * @returns {Promise<boolean>} Whether the user is a maintainer
+     */
     async function isMaintainer(username) {
       try {
         return (
diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
index 7ef825a3ca17..5bea4c255d13 100644
--- a/ci/github-script/prepare.js
+++ b/ci/github-script/prepare.js
@@ -1,6 +1,37 @@
 const { classify } = require('../supportedBranches.js')
 const { postReview } = require('./reviews.js')
 
+/**
+ * @typedef {Object} PrepareContext
+ * @property {any} github - GitHub API client
+ * @property {any} context - GitHub Actions context
+ * @property {any} core - GitHub Actions core utilities
+ * @property {boolean} dry - Whether to run in dry-run mode
+ */
+
+/**
+ * @typedef {Object} BranchClassification
+ * @property {string} branch - Branch name
+ * @property {string[]} type - Branch type(s)
+ * @property {boolean} [stable] - Whether branch is stable
+ * @property {string} [version] - Branch version
+ * @property {number} order - Branch priority order
+ */
+
+/**
+ * @typedef {Object} MergeBaseResult
+ * @property {string} branch - Branch name
+ * @property {number} order - Branch priority order
+ * @property {string} version - Branch version
+ * @property {number} commits - Number of commits
+ * @property {string} sha - Merge base SHA
+ */
+
+/**
+ * Prepare a pull request for CI checks by validating branches and computing merge bases
+ * @param {PrepareContext} params - Script parameters
+ * @returns {Promise<void>}
+ */
 module.exports = async ({ github, context, core, dry }) => {
   const pull_number = context.payload.pull_request.number
 
@@ -85,6 +116,11 @@ module.exports = async ({ github, context, core, dry }) => {
         .filter(({ stable, type }) => type.includes('primary') && stable)
         .sort((a, b) => b.version.localeCompare(a.version))
 
+      /**
+       * Calculate the merge base between a branch and the PR head
+       * @param {BranchClassification} params - Branch classification
+       * @returns {Promise<MergeBaseResult>}
+       */
       async function mergeBase({ branch, order, version }) {
         const { data } = await github.rest.repos.compareCommitsWithBasehead({
           ...context.repo,
diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
index 07a77a5fec0d..526bdad161cc 100644
--- a/ci/github-script/reviewers.js
+++ b/ci/github-script/reviewers.js
@@ -1,3 +1,23 @@
+/**
+ * @typedef {Object} ReviewersContext
+ * @property {any} github - GitHub API client
+ * @property {any} context - GitHub Actions context
+ * @property {any} core - GitHub Actions core utilities
+ * @property {Function} log - Logging function
+ * @property {boolean} dry - Whether to run in dry-run mode
+ * @property {any} pull_request - Pull request object
+ * @property {any[]} reviews - Existing reviews
+ * @property {number[]} maintainers - Array of maintainer user IDs
+ * @property {string[]} owners - Array of owner handles (users or teams)
+ * @property {Function} getTeamMembers - Function to get team members
+ * @property {Function} getUser - Function to get user by ID
+ */
+
+/**
+ * Handle reviewer assignments for a pull request
+ * @param {ReviewersContext} params - Reviewers context parameters
+ * @returns {Promise<boolean>} Whether "needs: reviewers" label should be set
+ */
 async function handleReviewers({
   github,
   context,
diff --git a/ci/github-script/reviews.js b/ci/github-script/reviews.js
index f10f141d84cb..6f27e1a06ef4 100644
--- a/ci/github-script/reviews.js
+++ b/ci/github-script/reviews.js
@@ -1,3 +1,17 @@
+/**
+ * @typedef {Object} ReviewContext
+ * @property {any} github - GitHub API client
+ * @property {any} context - GitHub Actions context
+ * @property {any} core - GitHub Actions core utilities
+ * @property {boolean} dry - Whether to run in dry-run mode
+ * @property {string} [body] - Optional review body content
+ */
+
+/**
+ * Dismiss all pending reviews from the github-actions bot
+ * @param {ReviewContext} params - Review context parameters
+ * @returns {Promise<void>}
+ */
 async function dismissReviews({ github, context, dry }) {
   const pull_number = context.payload.pull_request.number
 
@@ -36,6 +50,11 @@ async function dismissReviews({ github, context, dry }) {
   )
 }
 
+/**
+ * Post or update a review on a pull request
+ * @param {ReviewContext & { body: string }} params - Review context parameters with body
+ * @returns {Promise<void>}
+ */
 async function postReview({ github, context, core, dry, body }) {
   const pull_number = context.payload.pull_request.number
 
diff --git a/ci/github-script/withRateLimit.js b/ci/github-script/withRateLimit.js
index d1b1c756ea09..5363ca549608 100644
--- a/ci/github-script/withRateLimit.js
+++ b/ci/github-script/withRateLimit.js
@@ -1,6 +1,34 @@
+/**
+ * @typedef {Object} RateLimitConfig
+ * @property {any} github - GitHub API client
+ * @property {any} core - GitHub Actions core utilities
+ * @property {number} [maxConcurrent=1] - Maximum number of concurrent requests
+ */
+
+/**
+ * @typedef {Object} Stats
+ * @property {number} issues - Number of issues processed
+ * @property {number} prs - Number of pull requests processed
+ * @property {number} requests - Number of API requests made
+ * @property {number} artifacts - Number of artifacts downloaded
+ */
+
+/**
+ * @callback RateLimitCallback
+ * @param {Stats} stats - Statistics object for tracking API usage
+ * @returns {Promise<void>}
+ */
+
+/**
+ * Wraps GitHub API requests with rate limiting and throttling
+ * @param {RateLimitConfig} config - Rate limiting configuration
+ * @param {RateLimitCallback} callback - Callback function to execute with rate limiting
+ * @returns {Promise<void>}
+ */
 module.exports = async ({ github, core, maxConcurrent = 1 }, callback) => {
   const Bottleneck = require('bottleneck')
 
+  /** @type {Stats} */
   const stats = {
     issues: 0,
     prs: 0,
@@ -33,6 +61,10 @@ module.exports = async ({ github, core, maxConcurrent = 1 }, callback) => {
     else return allLimits.schedule(request.bind(null, options))
   })
 
+  /**
+   * Update the rate limit reservoir based on remaining GitHub API requests
+   * @returns {Promise<void>}
+   */
   async function updateReservoir() {
     let response
     try {
