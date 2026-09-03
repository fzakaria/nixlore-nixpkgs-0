From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/check-target-branch-policy: add exemption for kernels
Date: Thu, 03 Sep 2026 21:56:40 +0000
Message-ID: <559665.patch.580351438842@nixpkgs.nixlore.dev>
In-Reply-To: <559665@nixpkgs.nixlore.dev>
References: <559665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559665/commits/580351438842c387a3fac92226e2dacfbcda8f0c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kernel updates go to staging-nixos, they shouldn't be flagged

(cherry picked from commit 5a4d138f793e25c6a108a4ccdf9bc442d58003c5)
---
 .../check-target-branch-policy.test.ts        | 30 +++++++++++++++++--
 .../check-target-branch-policy.ts             |  5 +++-
 2 files changed, 31 insertions(+), 4 deletions(-)

diff --git a/ci/github-script/check-target-branch-policy.test.ts b/ci/github-script/check-target-branch-policy.test.ts
index 008b88c97524..1dd5d28e768f 100644
--- a/ci/github-script/check-target-branch-policy.test.ts
+++ b/ci/github-script/check-target-branch-policy.test.ts
@@ -161,7 +161,31 @@ const cases: Array<{
     expected: 'mass-rebuild',
   },
   {
-    name: 'kernel exemption suppresses a possible mass rebuild',
+    name: 'kernels-org exemption suppresses a possible mass rebuild',
+    facts: {
+      maxRebuildCount: 999,
+      onlyChangedFile: 'pkgs/os-specific/linux/kernel/kernels-org.json',
+    },
+    expected: 'dismiss',
+  },
+  {
+    name: 'kernels-org exemption suppresses a definite mass rebuild',
+    facts: {
+      maxRebuildCount: 1000,
+      onlyChangedFile: 'pkgs/os-specific/linux/kernel/kernels-org.json',
+    },
+    expected: 'dismiss',
+  },
+  {
+    name: 'kernels-org exemption suppresses a NixOS test rebuild',
+    facts: {
+      rebuildsAllTests: true,
+      onlyChangedFile: 'pkgs/os-specific/linux/kernel/kernels-org.json',
+    },
+    expected: 'dismiss',
+  },
+  {
+    name: 'xanmod kernel exemption suppresses a possible mass rebuild',
     facts: {
       maxRebuildCount: 999,
       onlyChangedFile: 'pkgs/os-specific/linux/kernel/xanmod-kernels.nix',
@@ -169,7 +193,7 @@ const cases: Array<{
     expected: 'dismiss',
   },
   {
-    name: 'kernel exemption suppresses a definite mass rebuild',
+    name: 'xanmod kernel exemption suppresses a definite mass rebuild',
     facts: {
       maxRebuildCount: 1000,
       onlyChangedFile: 'pkgs/os-specific/linux/kernel/xanmod-kernels.nix',
@@ -177,7 +201,7 @@ const cases: Array<{
     expected: 'dismiss',
   },
   {
-    name: 'kernel exemption suppresses a NixOS test rebuild',
+    name: 'xanmod kernel exemption suppresses a NixOS test rebuild',
     facts: {
       rebuildsAllTests: true,
       onlyChangedFile: 'pkgs/os-specific/linux/kernel/xanmod-kernels.nix',
diff --git a/ci/github-script/check-target-branch-policy.ts b/ci/github-script/check-target-branch-policy.ts
index 288fdeecdf4d..a5367ded6925 100644
--- a/ci/github-script/check-target-branch-policy.ts
+++ b/ci/github-script/check-target-branch-policy.ts
@@ -62,9 +62,12 @@ export function evaluateTargetBranchPolicy({
     shouldCheckNixosRebuild,
   } = getTargetBranchPolicy({ base, head })
 
+  // https://github.com/NixOS/nixpkgs/pull/553786#issuecomment-5510286851
+  // kernels-org should go to staging-nixos (or master) and staging-nixos-xx.xx (or release-xx.xx) when backported
   // https://github.com/NixOS/nixpkgs/pull/521157
-  // These should go to master and release-xx.xx when backported
+  // xanmod should go to master and release-xx.xx when backported
   const isExemptKernelUpdate =
+    onlyChangedFile === 'pkgs/os-specific/linux/kernel/kernels-org.json' ||
     onlyChangedFile === 'pkgs/os-specific/linux/kernel/xanmod-kernels.nix'
 
   // https://github.com/NixOS/nixpkgs/pull/483194#issuecomment-3793393218
