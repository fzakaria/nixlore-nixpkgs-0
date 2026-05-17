From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/check-target-branch: disable review for xanmod kernels
Date: Sun, 17 May 2026 18:31:21 +0000
Message-ID: <521334.patch.92b8eb829c5d@nixpkgs.nixlore.dev>
In-Reply-To: <521334@nixpkgs.nixlore.dev>
References: <521334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521334/commits/92b8eb829c5d3ce62f11a9bb0d9b0b6eafe00d2c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updates should go to master or release branches

(cherry picked from commit adabcdead39fdb06f8c93b830d16ddda34fdb779)
---
 ci/github-script/check-target-branch.js | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/ci/github-script/check-target-branch.js b/ci/github-script/check-target-branch.js
index a31520c02fc6..cdb2670aeac0 100644
--- a/ci/github-script/check-target-branch.js
+++ b/ci/github-script/check-target-branch.js
@@ -105,7 +105,7 @@ async function checkTargetBranch({ github, context, core, dry }) {
   // These should go to staging-nixos instead of master,
   // but release-xx.xx (not staging-xx.xx) when backported
   let isExemptKernelUpdate = false
-  if (prInfo.changed_files === 1 && base.startsWith('release-')) {
+  if (prInfo.changed_files === 1) {
     const changedFiles = (
       await github.rest.pulls.listFiles({
         ...context.repo,
@@ -114,8 +114,11 @@ async function checkTargetBranch({ github, context, core, dry }) {
     ).data
     isExemptKernelUpdate =
       changedFiles.length === 1 &&
-      changedFiles[0].filename ===
-        'pkgs/os-specific/linux/kernel/kernels-org.json'
+      (changedFiles[0].filename ===
+        'pkgs/os-specific/linux/kernel/xanmod-kernels.nix' ||
+        (base.startsWith('release-') &&
+          changedFiles[0].filename ===
+            'pkgs/os-specific/linux/kernel/kernels-org.json'))
   }
 
   // https://github.com/NixOS/nixpkgs/pull/483194#issuecomment-3793393218
