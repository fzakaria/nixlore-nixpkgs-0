From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] github-script: import official GitHub Actions types
Date: Tue, 11 Nov 2025 10:12:17 +0000
Message-ID: <460627.patch.eeede7ebb374@nixpkgs.nixlore.dev>
In-Reply-To: <460627@nixpkgs.nixlore.dev>
References: <460627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460627/commits/eeede7ebb374f8c7e844bab371990f80c6e06858
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace generic 'any' types with official type imports from @actions
packages for better type safety:
- GitHub API client (Octokit) types from @actions/github
- GitHub Actions context types
- Core utilities types from @actions/core
- Custom GitHubArtifact type for REST API artifacts (includes digest field)
---
 ci/github-script/commits.js       | 11 ++++++++---
 ci/github-script/get-teams.js     | 11 ++++++++---
 ci/github-script/merge.js         | 11 ++++++++---
 ci/github-script/prepare.js       | 11 ++++++++---
 ci/github-script/reviewers.js     | 11 ++++++++---
 ci/github-script/reviews.js       | 11 ++++++++---
 ci/github-script/withRateLimit.js |  8 ++++++--
 7 files changed, 54 insertions(+), 20 deletions(-)

diff --git a/ci/github-script/commits.js b/ci/github-script/commits.js
index b16b891544e9..29f23ef2f899 100644
--- a/ci/github-script/commits.js
+++ b/ci/github-script/commits.js
@@ -1,8 +1,13 @@
+/**
+ * @typedef {import('@actions/github/lib/context').Context} GitHubContext
+ * @typedef {ReturnType<typeof import('@actions/github').getOctokit>} GitHubClient
+ */
+
 /**
  * @typedef {Object} CommitsContext
- * @property {any} github - GitHub API client
- * @property {any} context - GitHub Actions context
- * @property {any} core - GitHub Actions core utilities
+ * @property {GitHubClient} github - GitHub API client (Octokit instance)
+ * @property {GitHubContext} context - GitHub Actions context
+ * @property {typeof import('@actions/core')} core - GitHub Actions core utilities
  * @property {boolean} dry - Whether to run in dry-run mode
  * @property {boolean} cherryPicks - Whether to check cherry-picks
  */
diff --git a/ci/github-script/get-teams.js b/ci/github-script/get-teams.js
index eef0ae50b932..6344628934a4 100644
--- a/ci/github-script/get-teams.js
+++ b/ci/github-script/get-teams.js
@@ -5,11 +5,16 @@ const excludeTeams = [
   /^nixpkgs-committers$/,
 ]
 
+/**
+ * @typedef {import('@actions/github/lib/context').Context} GitHubContext
+ * @typedef {ReturnType<typeof import('@actions/github').getOctokit>} GitHubClient
+ */
+
 /**
  * @typedef {Object} ScriptContext
- * @property {any} github - GitHub API client
- * @property {any} context - GitHub Actions context
- * @property {any} core - GitHub Actions core utilities
+ * @property {GitHubClient} github - GitHub API client (Octokit instance)
+ * @property {GitHubContext} context - GitHub Actions context
+ * @property {typeof import('@actions/core')} core - GitHub Actions core utilities
  * @property {string} [outFile] - Optional output file path
  */
 
diff --git a/ci/github-script/merge.js b/ci/github-script/merge.js
index 53cb88f49bda..67a7808b62b0 100644
--- a/ci/github-script/merge.js
+++ b/ci/github-script/merge.js
@@ -19,11 +19,16 @@ const { classify } = require('../supportedBranches.js')
  * @property {boolean} result - Whether all requirements are met
  */
 
+/**
+ * @typedef {import('@actions/github/lib/context').Context} GitHubContext
+ * @typedef {ReturnType<typeof import('@actions/github').getOctokit>} GitHubClient
+ */
+
 /**
  * @typedef {Object} MergeContext
- * @property {any} github - GitHub API client
- * @property {any} context - GitHub Actions context
- * @property {any} core - GitHub Actions core utilities
+ * @property {GitHubClient} github - GitHub API client (Octokit instance)
+ * @property {GitHubContext} context - GitHub Actions context
+ * @property {typeof import('@actions/core')} core - GitHub Actions core utilities
  * @property {Function} log - Logging function
  * @property {boolean} dry - Whether to run in dry-run mode
  * @property {any} pull_request - Pull request object
diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
index 5bea4c255d13..51fd641b3af1 100644
--- a/ci/github-script/prepare.js
+++ b/ci/github-script/prepare.js
@@ -1,11 +1,16 @@
 const { classify } = require('../supportedBranches.js')
 const { postReview } = require('./reviews.js')
 
+/**
+ * @typedef {import('@actions/github/lib/context').Context} GitHubContext
+ * @typedef {ReturnType<typeof import('@actions/github').getOctokit>} GitHubClient
+ */
+
 /**
  * @typedef {Object} PrepareContext
- * @property {any} github - GitHub API client
- * @property {any} context - GitHub Actions context
- * @property {any} core - GitHub Actions core utilities
+ * @property {GitHubClient} github - GitHub API client (Octokit instance)
+ * @property {GitHubContext} context - GitHub Actions context
+ * @property {typeof import('@actions/core')} core - GitHub Actions core utilities
  * @property {boolean} dry - Whether to run in dry-run mode
  */
 
diff --git a/ci/github-script/reviewers.js b/ci/github-script/reviewers.js
index 526bdad161cc..60b1675c86fd 100644
--- a/ci/github-script/reviewers.js
+++ b/ci/github-script/reviewers.js
@@ -1,8 +1,13 @@
+/**
+ * @typedef {import('@actions/github/lib/context').Context} GitHubContext
+ * @typedef {ReturnType<typeof import('@actions/github').getOctokit>} GitHubClient
+ */
+
 /**
  * @typedef {Object} ReviewersContext
- * @property {any} github - GitHub API client
- * @property {any} context - GitHub Actions context
- * @property {any} core - GitHub Actions core utilities
+ * @property {GitHubClient} github - GitHub API client (Octokit instance)
+ * @property {GitHubContext} context - GitHub Actions context
+ * @property {typeof import('@actions/core')} core - GitHub Actions core utilities
  * @property {Function} log - Logging function
  * @property {boolean} dry - Whether to run in dry-run mode
  * @property {any} pull_request - Pull request object
diff --git a/ci/github-script/reviews.js b/ci/github-script/reviews.js
index 6f27e1a06ef4..843d7b4debfa 100644
--- a/ci/github-script/reviews.js
+++ b/ci/github-script/reviews.js
@@ -1,8 +1,13 @@
+/**
+ * @typedef {import('@actions/github/lib/context').Context} GitHubContext
+ * @typedef {ReturnType<typeof import('@actions/github').getOctokit>} GitHubClient
+ */
+
 /**
  * @typedef {Object} ReviewContext
- * @property {any} github - GitHub API client
- * @property {any} context - GitHub Actions context
- * @property {any} core - GitHub Actions core utilities
+ * @property {GitHubClient} github - GitHub API client (Octokit instance)
+ * @property {GitHubContext} context - GitHub Actions context
+ * @property {typeof import('@actions/core')} core - GitHub Actions core utilities
  * @property {boolean} dry - Whether to run in dry-run mode
  * @property {string} [body] - Optional review body content
  */
diff --git a/ci/github-script/withRateLimit.js b/ci/github-script/withRateLimit.js
index 5363ca549608..9bcde8ee68b8 100644
--- a/ci/github-script/withRateLimit.js
+++ b/ci/github-script/withRateLimit.js
@@ -1,7 +1,11 @@
+/**
+ * @typedef {ReturnType<typeof import('@actions/github').getOctokit>} GitHubClient
+ */
+
 /**
  * @typedef {Object} RateLimitConfig
- * @property {any} github - GitHub API client
- * @property {any} core - GitHub Actions core utilities
+ * @property {GitHubClient} github - GitHub API client (Octokit instance)
+ * @property {typeof import('@actions/core')} core - GitHub Actions core utilities
  * @property {number} [maxConcurrent=1] - Maximum number of concurrent requests
  */
 
