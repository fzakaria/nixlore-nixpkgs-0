From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/lint: fully skip the `commits` job in Merge Queues
Date: Thu, 18 Dec 2025 21:27:36 +0000
Message-ID: <472184.patch.b9bafb4540a2@nixpkgs.nixlore.dev>
In-Reply-To: <472184@nixpkgs.nixlore.dev>
References: <472184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472184/commits/b9bafb4540a27f059e99851ab863a75ef25da3b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Follow-up to 7cf59724104ef43e73e96176acbb8a5be79b1921

While the JS script already returned early, we can save a few resources
by skipping the job entirely when there's no `pull_request` context.

(cherry picked from commit 7cfe9b8c8531a6b6d97fbaaed20779d594ab1e76)
---
 .github/workflows/lint.yml       | 5 +++++
 ci/github-script/lint-commits.js | 3 +--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
index c0e82c194eae..3e733c06cf6b 100644
--- a/.github/workflows/lint.yml
+++ b/.github/workflows/lint.yml
@@ -126,6 +126,11 @@ jobs:
           fi
 
   commits:
+    # Only check commits if we have access to the pull_request context.
+    #
+    # Luckily there's no need to lint commit messages in the Merge Queue, because
+    # changes to the target branch can't change commit messages on the base branch.
+    if: ${{ github.event.pull_request.number }}
     runs-on: ubuntu-slim
     timeout-minutes: 5
     steps:
diff --git a/ci/github-script/lint-commits.js b/ci/github-script/lint-commits.js
index 1824c538b22f..4905517a142e 100644
--- a/ci/github-script/lint-commits.js
+++ b/ci/github-script/lint-commits.js
@@ -9,8 +9,7 @@ const { classify } = require('../supportedBranches.js')
  * }} CheckCommitMessagesProps
  */
 async function checkCommitMessages({ github, context, core }) {
-  // Do not run on merge groups: it'd be much harder, and there is no need
-  // (changes to the target branch can't change commit messages on the base branch).
+  // This check should only be run when we have the pull_request context.
   const pull_number = context.payload.pull_request?.number
   if (!pull_number) {
     core.info('This is not a pull request. Skipping checks.')
