From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ci/github-script/prepare: determine changed files
Date: Wed, 20 Aug 2025 16:58:17 +0000
Message-ID: <435325.patch.9b0135b3477b@nixpkgs.nixlore.dev>
In-Reply-To: <435325@nixpkgs.nixlore.dev>
References: <435325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435325/commits/9b0135b3477b07c53dcf0c58dfe0963e5e2e96e4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 46a1b0a7bc7a424a84f7660f31ab205ddee68368)
---
 .github/workflows/pr.yml    | 16 +---------------
 ci/github-script/prepare.js | 11 +++++++++++
 2 files changed, 12 insertions(+), 15 deletions(-)

diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
index 51b0d41ddf1d..a09c51eeae7e 100644
--- a/.github/workflows/pr.yml
+++ b/.github/workflows/pr.yml
@@ -28,7 +28,7 @@ jobs:
       mergedSha: ${{ steps.prepare.outputs.mergedSha }}
       targetSha: ${{ steps.prepare.outputs.targetSha }}
       systems: ${{ steps.prepare.outputs.systems }}
-      touched: ${{ steps.files.outputs.touched }}
+      touched: ${{ steps.prepare.outputs.touched }}
     steps:
       - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
         with:
@@ -44,20 +44,6 @@ jobs:
               core,
             })
 
-      - name: Determine changed files
-        id: files
-        uses: actions/github-script@60a0d83039c74a4aee543508d2ffcb1c3799cdea # v7.0.1
-        with:
-          script: |
-            const files = (await github.paginate(github.rest.pulls.listFiles, {
-              ...context.repo,
-              pull_number: context.payload.pull_request.number,
-              per_page: 100,
-            })).map(file => file.filename)
-
-            if (files.includes('ci/pinned.json')) core.setOutput('touched', ['pinned'])
-            else core.setOutput('touched', [])
-
   check:
     name: Check
     needs: [prepare]
diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
index 1f56a502ca8a..d47dd86308dd 100644
--- a/ci/github-script/prepare.js
+++ b/ci/github-script/prepare.js
@@ -68,6 +68,17 @@ module.exports = async ({ github, context, core }) => {
     core.setOutput('head', headClassification)
     core.info('head classification:', headClassification)
 
+    const files = (
+      await github.paginate(github.rest.pulls.listFiles, {
+        ...context.repo,
+        pull_number: context.payload.pull_request.number,
+        per_page: 100,
+      })
+    ).map((file) => file.filename)
+
+    if (files.includes('ci/pinned.json')) core.setOutput('touched', ['pinned'])
+    else core.setOutput('touched', [])
+
     return
   }
   throw new Error(
