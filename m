From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ci/github-script/prepare: refactor
Date: Wed, 20 Aug 2025 13:22:36 +0000
Message-ID: <435265.patch.64d1d69b9f25@nixpkgs.nixlore.dev>
In-Reply-To: <435265@nixpkgs.nixlore.dev>
References: <435265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435265/commits/64d1d69b9f25fb7cbe9e20779e39ba8f5f33e4da
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using core.info instead of console.log and simplifying the arguments for
API calls a bit.

(cherry picked from commit a8cb53611b734a491dc1a9e620ee182ece12c5de)
---
 ci/github-script/prepare.js | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
index 88201e5fdab1..60225db0635e 100644
--- a/ci/github-script/prepare.js
+++ b/ci/github-script/prepare.js
@@ -1,18 +1,19 @@
-module.exports = async ({ github, context, core }) => {
+module.exports = async function ({ github, context, core }) {
+  const pull_number = context.payload.pull_request.number
+
   for (const retryInterval of [5, 10, 20, 40, 80]) {
-    console.log('Checking whether the pull request can be merged...')
+    core.info('Checking whether the pull request can be merged...')
     const prInfo = (
       await github.rest.pulls.get({
-        owner: context.repo.owner,
-        repo: context.repo.repo,
-        pull_number: context.payload.pull_request.number,
+        ...context.repo,
+        pull_number,
       })
     ).data
 
     if (prInfo.state !== 'open') throw new Error('PR is not open anymore.')
 
     if (prInfo.mergeable == null) {
-      console.log(
+      core.info(
         `GitHub is still computing whether this PR can be merged, waiting ${retryInterval} seconds before trying again...`,
       )
       await new Promise((resolve) => setTimeout(resolve, retryInterval * 1000))
@@ -22,31 +23,29 @@ module.exports = async ({ github, context, core }) => {
     let mergedSha, targetSha
 
     if (prInfo.mergeable) {
-      console.log('The PR can be merged.')
+      core.info('The PR can be merged.')
 
       mergedSha = prInfo.merge_commit_sha
       targetSha = (
         await github.rest.repos.getCommit({
-          owner: context.repo.owner,
-          repo: context.repo.repo,
+          ...context.repo,
           ref: prInfo.merge_commit_sha,
         })
       ).data.parents[0].sha
     } else {
-      console.log('The PR has a merge conflict.')
+      core.warning('The PR has a merge conflict.')
 
       mergedSha = prInfo.head.sha
       targetSha = (
         await github.rest.repos.compareCommitsWithBasehead({
-          owner: context.repo.owner,
-          repo: context.repo.repo,
+          ...context.repo,
           basehead: `${prInfo.base.sha}...${prInfo.head.sha}`,
         })
       ).data.merge_base_commit.sha
     }
 
-    console.log(
-      `Checking the commits:\nmerged:${mergedSha}\ntarget:${targetSha}`,
+    core.info(
+      `Checking the commits:\nmerged: ${mergedSha}\ntarget: ${targetSha}`,
     )
     core.setOutput('mergedSha', mergedSha)
     core.setOutput('targetSha', targetSha)
