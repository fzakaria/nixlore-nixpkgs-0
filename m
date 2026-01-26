From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ci/github-script/check-target-branch: loosen staging threshold for home-assistant
Date: Mon, 26 Jan 2026 23:21:57 +0000
Message-ID: <484208.patch.1fb1e94ae1e6@nixpkgs.nixlore.dev>
In-Reply-To: <484208@nixpkgs.nixlore.dev>
References: <484208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484208/commits/1fb1e94ae1e6bb976704d28a8db329478adb4a2e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cd6bc04a06a70c80fd95416682ddccd0240cf0bc)
---
 ci/github-script/check-target-branch.js | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/ci/github-script/check-target-branch.js b/ci/github-script/check-target-branch.js
index 8c28921b52ce..9f79388d9b04 100644
--- a/ci/github-script/check-target-branch.js
+++ b/ci/github-script/check-target-branch.js
@@ -90,11 +90,21 @@ async function checkTargetBranch({ github, context, core, dry }) {
   )
   const rebuildsAllTests =
     changed.attrdiff.changed.includes('nixosTests.simple')
+
+  // https://github.com/NixOS/nixpkgs/pull/483194#issuecomment-3793393218
+  const isExemptHomeAssistantUpdate =
+    maxRebuildCount <= 1500 && head === 'wip-home-assistant'
+
   core.info(
-    `checkTargetBranch: PR causes ${maxRebuildCount} rebuilds and ${rebuildsAllTests ? 'does' : 'does not'} rebuild all NixOS tests.`,
+    [
+      `checkTargetBranch: this PR:`,
+      `  * causes ${maxRebuildCount} rebuilds`,
+      `  * ${rebuildsAllTests ? 'rebuilds' : 'does not rebuild'} all NixOS tests`,
+      `  * ${isExemptHomeAssistantUpdate ? 'is' : 'is not'} an exempt home-assistant update`,
+    ].join('\n'),
   )
 
-  if (maxRebuildCount >= 1000) {
+  if (maxRebuildCount >= 1000 && !isExemptHomeAssistantUpdate) {
     const desiredBranch =
       base === 'master' ? 'staging' : `staging-${split(base).version}`
     const body = [
@@ -142,7 +152,7 @@ async function checkTargetBranch({ github, context, core, dry }) {
     })
 
     throw new Error('This PR is against the wrong branch.')
-  } else if (maxRebuildCount >= 500) {
+  } else if (maxRebuildCount >= 500 && !isExemptHomeAssistantUpdate) {
     const stagingBranch =
       base === 'master' ? 'staging' : `staging-${split(base).version}`
     const body = [
