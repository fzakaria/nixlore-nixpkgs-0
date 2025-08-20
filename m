From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ci/github-script/prepare: fix logging of branch classification
Date: Wed, 20 Aug 2025 16:58:18 +0000
Message-ID: <435325.patch.1e8419b52e69@nixpkgs.nixlore.dev>
In-Reply-To: <435325@nixpkgs.nixlore.dev>
References: <435325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435325/commits/1e8419b52e69ca0189a41e83f71329ccaaabe1f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logging objects to stdout is not possible with `core.info`, so we
fallback to `console.log` instead. There's no functional difference for
these anyway.

(cherry picked from commit f94fd64d53b9b5ca371bbd908a70b719beec3d90)
---
 ci/github-script/prepare.js | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/prepare.js b/ci/github-script/prepare.js
index d47dd86308dd..fb000cb6820a 100644
--- a/ci/github-script/prepare.js
+++ b/ci/github-script/prepare.js
@@ -58,7 +58,7 @@ module.exports = async ({ github, context, core }) => {
 
     const baseClassification = classify(base.ref)
     core.setOutput('base', baseClassification)
-    core.info('base classification:', baseClassification)
+    console.log('base classification:', baseClassification)
 
     const headClassification =
       base.repo.full_name === head.repo.full_name
@@ -66,7 +66,7 @@ module.exports = async ({ github, context, core }) => {
         : // PRs from forks are always considered WIP.
           { type: ['wip'] }
     core.setOutput('head', headClassification)
-    core.info('head classification:', headClassification)
+    console.log('head classification:', headClassification)
 
     const files = (
       await github.paginate(github.rest.pulls.listFiles, {
