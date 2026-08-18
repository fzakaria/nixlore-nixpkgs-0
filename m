From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ci/github-script: add npm scripts
Date: Tue, 18 Aug 2026 02:51:38 +0000
Message-ID: <553786.patch.198d0cd4732c@nixpkgs.nixlore.dev>
In-Reply-To: <553786@nixpkgs.nixlore.dev>
References: <553786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553786/commits/198d0cd4732c71bdf6baa76cbc9f4d9701fd6926
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows running `npm run typecheck` or `npm test`.
---
 .github/workflows/check.yml   | 4 ++--
 ci/github-script/package.json | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index 8a8412701554..7ee2d0c158b7 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -159,8 +159,8 @@ jobs:
         run: ln -s "$PWD/trusted/ci/github-script/node_modules" untrusted/ci/github-script/node_modules
         working-directory: nixpkgs
 
-      - name: Type-check ci/github-script
-        run: tsc --build
+      - name: Check ci/github-script
+        run: npm test
         working-directory: nixpkgs/untrusted/ci/github-script
 
   owners:
diff --git a/ci/github-script/package.json b/ci/github-script/package.json
index bba0431f80e2..e495941ca4cc 100644
--- a/ci/github-script/package.json
+++ b/ci/github-script/package.json
@@ -1,5 +1,9 @@
 {
   "private": true,
+  "scripts": {
+    "typecheck": "tsc --build",
+    "test": "npm run typecheck"
+  },
   "//": [
     "Keep `@actions/core` and `@actions/github` in sync with",
     "https://github.com/actions/github-script/blob/main/package.json."
