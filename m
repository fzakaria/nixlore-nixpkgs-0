From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ci/github-script: add npm scripts
Date: Fri, 28 Aug 2026 08:10:52 +0000
Message-ID: <557297.patch.7c2242edbc45@nixpkgs.nixlore.dev>
In-Reply-To: <557297@nixpkgs.nixlore.dev>
References: <557297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557297/commits/7c2242edbc45cbc68ba7158296cd4d3751988b19
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows running `npm run typecheck` or `npm test`.

(cherry picked from commit 198d0cd4732c71bdf6baa76cbc9f4d9701fd6926)
---
 .github/workflows/check.yml   | 4 ++--
 ci/github-script/package.json | 4 ++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index a39d972d2990..e30e2f819e44 100644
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
