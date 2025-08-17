From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ci/github-script/prepare: run biome
Date: Sun, 17 Aug 2025 19:54:24 +0000
Message-ID: <434541.patch.f5d3e433680a@nixpkgs.nixlore.dev>
In-Reply-To: <434541@nixpkgs.nixlore.dev>
References: <434541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434541/commits/f5d3e433680a6761d729926c732f85d7205a729d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be added to treefmt in a different commit / PR.
---
 ci/github-script/prepare.js | 60 ++++++++++++++++++++++---------------
 1 file changed, 36 insertions(+), 24 deletions(-)

diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
index 967934bc2d7e..88201e5fdab1 100644
--- a/ci/github-script/prepare.js
+++ b/ci/github-script/prepare.js
@@ -1,46 +1,58 @@
-module.exports = async function ({ github, context, core }) {
+module.exports = async ({ github, context, core }) => {
   for (const retryInterval of [5, 10, 20, 40, 80]) {
-    console.log("Checking whether the pull request can be merged...")
-    const prInfo = (await github.rest.pulls.get({
-      owner: context.repo.owner,
-      repo: context.repo.repo,
-      pull_number: context.payload.pull_request.number
-    })).data
+    console.log('Checking whether the pull request can be merged...')
+    const prInfo = (
+      await github.rest.pulls.get({
+        owner: context.repo.owner,
+        repo: context.repo.repo,
+        pull_number: context.payload.pull_request.number,
+      })
+    ).data
 
-    if (prInfo.state != 'open') throw new Error ("PR is not open anymore.")
+    if (prInfo.state !== 'open') throw new Error('PR is not open anymore.')
 
     if (prInfo.mergeable == null) {
-      console.log(`GitHub is still computing whether this PR can be merged, waiting ${retryInterval} seconds before trying again...`)
-      await new Promise(resolve => setTimeout(resolve, retryInterval * 1000))
+      console.log(
+        `GitHub is still computing whether this PR can be merged, waiting ${retryInterval} seconds before trying again...`,
+      )
+      await new Promise((resolve) => setTimeout(resolve, retryInterval * 1000))
       continue
     }
 
     let mergedSha, targetSha
 
     if (prInfo.mergeable) {
-      console.log("The PR can be merged.")
+      console.log('The PR can be merged.')
 
       mergedSha = prInfo.merge_commit_sha
-      targetSha = (await github.rest.repos.getCommit({
-        owner: context.repo.owner,
-        repo: context.repo.repo,
-        ref: prInfo.merge_commit_sha
-      })).data.parents[0].sha
+      targetSha = (
+        await github.rest.repos.getCommit({
+          owner: context.repo.owner,
+          repo: context.repo.repo,
+          ref: prInfo.merge_commit_sha,
+        })
+      ).data.parents[0].sha
     } else {
-      console.log("The PR has a merge conflict.")
+      console.log('The PR has a merge conflict.')
 
       mergedSha = prInfo.head.sha
-      targetSha = (await github.rest.repos.compareCommitsWithBasehead({
-        owner: context.repo.owner,
-        repo: context.repo.repo,
-        basehead: `${prInfo.base.sha}...${prInfo.head.sha}`
-      })).data.merge_base_commit.sha
+      targetSha = (
+        await github.rest.repos.compareCommitsWithBasehead({
+          owner: context.repo.owner,
+          repo: context.repo.repo,
+          basehead: `${prInfo.base.sha}...${prInfo.head.sha}`,
+        })
+      ).data.merge_base_commit.sha
     }
 
-    console.log(`Checking the commits:\nmerged:${mergedSha}\ntarget:${targetSha}`)
+    console.log(
+      `Checking the commits:\nmerged:${mergedSha}\ntarget:${targetSha}`,
+    )
     core.setOutput('mergedSha', mergedSha)
     core.setOutput('targetSha', targetSha)
     return
   }
-  throw new Error("Not retrying anymore. It's likely that GitHub is having internal issues: check https://www.githubstatus.com.")
+  throw new Error(
+    "Not retrying anymore. It's likely that GitHub is having internal issues: check https://www.githubstatus.com.",
+  )
 }
