From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci: get supported systems from the target branch
Date: Sun, 01 Mar 2026 21:23:14 +0000
Message-ID: <495615.patch.5bec68737289@nixpkgs.nixlore.dev>
In-Reply-To: <495615@nixpkgs.nixlore.dev>
References: <495615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495615/commits/5bec687372894232b2dcd8d3f2170efe4352c324
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fcb9bf6c05936a18958d89010b8cad0273d11936)
---
 .github/workflows/merge-group.yml    | 19 +++++++++++++------
 ci/github-script/prepare.js          |  4 +++-
 ci/github-script/supportedSystems.js | 10 ++++++++++
 ci/supportedSystems.json             |  6 ------
 4 files changed, 26 insertions(+), 13 deletions(-)
 create mode 100644 ci/github-script/supportedSystems.js
 delete mode 100644 ci/supportedSystems.json

diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
index 0c5291a9b725..cfe1f7b391a4 100644
--- a/.github/workflows/merge-group.yml
+++ b/.github/workflows/merge-group.yml
@@ -29,7 +29,7 @@ jobs:
         with:
           persist-credentials: false
           sparse-checkout: |
-            ci/supportedSystems.json
+            ci/github-script/supportedSystems.js
 
       - id: prepare
         uses: actions/github-script@ed597411d8f924073f98dfc5c65a23a2325f34cd # v8.0.0
@@ -39,6 +39,8 @@ jobs:
         with:
           script: |
             const { classify } = require('./ci/supportedBranches.js')
+            const supportedSystems = require('./ci/github-script/supportedSystems.js')
+
             const baseBranch = (
               context.payload.merge_group?.base_ref ??
               context.payload.pull_request.base.ref
@@ -47,11 +49,16 @@ jobs:
             core.setOutput('base', baseClassification)
             core.info('base classification:', baseClassification)
 
-            core.setOutput('mergedSha', context.payload.merge_group?.head_sha ?? process.env.MERGED_SHA)
-            core.info(`mergedSha: ${context.payload.merge_group?.head_sha ?? process.env.MERGED_SHA}`)
-            core.setOutput('targetSha', context.payload.merge_group?.base_sha ?? process.env.TARGET_SHA)
-            core.info(`targetSha: ${context.payload.merge_group?.base_sha ?? process.env.TARGET_SHA}`)
-            core.setOutput('systems', require('./ci/supportedSystems.json'))
+            const mergedSha = context.payload.merge_group?.head_sha ?? process.env.MERGED_SHA
+            core.setOutput('mergedSha', mergedSha)
+            core.info(`mergedSha: ${mergedSha}`)
+
+            const targetSha = context.payload.merge_group?.base_sha ?? process.env.TARGET_SHA
+            core.setOutput('targetSha', targetSha)
+            core.info(`targetSha: ${targetSha}`)
+
+            const systems = await supportedSystems({ github, context, targetSha })
+            core.setOutput('systems', systems)
 
   check:
     name: Check
diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
index 005626c43ab5..dfe2d93f3d69 100644
--- a/ci/github-script/prepare.js
+++ b/ci/github-script/prepare.js
@@ -1,6 +1,7 @@
 const { classify } = require('../supportedBranches.js')
 const { postReview, dismissReviews } = require('./reviews.js')
 const reviewKey = 'prepare'
+const supportedSystems = require('./supportedSystems.js')
 
 module.exports = async ({ github, context, core, dry }) => {
   const pull_number = context.payload.pull_request.number
@@ -209,7 +210,8 @@ module.exports = async ({ github, context, core, dry }) => {
     core.setOutput('mergedSha', mergedSha)
     core.setOutput('targetSha', targetSha)
 
-    core.setOutput('systems', require('../supportedSystems.json'))
+    const systems = await supportedSystems({ github, context, targetSha })
+    core.setOutput('systems', systems)
 
     const files = (
       await github.paginate(github.rest.pulls.listFiles, {
diff --git a/ci/github-script/supportedSystems.js b/ci/github-script/supportedSystems.js
new file mode 100644
index 000000000000..2f7a762a0d05
--- /dev/null
+++ b/ci/github-script/supportedSystems.js
@@ -0,0 +1,10 @@
+module.exports = async ({ github, context, targetSha }) => {
+  const { content, encoding } = (
+    await github.rest.repos.getContent({
+      ...context.repo,
+      path: 'pkgs/top-level/release-supported-systems.json',
+      ref: targetSha,
+    })
+  ).data
+  return JSON.parse(Buffer.from(content, encoding).toString())
+}
diff --git a/ci/supportedSystems.json b/ci/supportedSystems.json
deleted file mode 100644
index 44c18f1abf0e..000000000000
--- a/ci/supportedSystems.json
+++ /dev/null
@@ -1,6 +0,0 @@
-[
-  "aarch64-linux",
-  "aarch64-darwin",
-  "x86_64-linux",
-  "x86_64-darwin"
-]
