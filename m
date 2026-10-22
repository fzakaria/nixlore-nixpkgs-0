From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/check-target-branch-policy: add exemption for kernel config
Date: Thu, 22 Oct 2026 17:33:06 +0000
Message-ID: <577469.patch.aeef360d9768@nixpkgs.nixlore.dev>
In-Reply-To: <577469@nixpkgs.nixlore.dev>
References: <577469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577469/commits/aeef360d976852187a3b582c2e24c6afbd1ec33a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
(cherry picked from commit c611bb7bac254a8884652bc0d5902285194f67c9)
---
 .../check-target-branch-policy.test.ts        | 36 +++++++++++++++++++
 .../check-target-branch-policy.ts             |  8 +++++
 2 files changed, 44 insertions(+)

diff --git a/ci/github-script/check-target-branch-policy.test.ts b/ci/github-script/check-target-branch-policy.test.ts
index 1dd5d28e768f..3ad81890b837 100644
--- a/ci/github-script/check-target-branch-policy.test.ts
+++ b/ci/github-script/check-target-branch-policy.test.ts
@@ -184,6 +184,42 @@ const cases: Array<{
     },
     expected: 'dismiss',
   },
+  {
+    name: 'kernel common-config exemption suppresses a possible mass rebuild on staging-nixos',
+    facts: {
+      base: 'staging-nixos',
+      maxRebuildCount: 999,
+      onlyChangedFile: 'pkgs/os-specific/linux/kernel/common-config.nix',
+    },
+    expected: 'dismiss',
+  },
+  {
+    name: 'kernel common-config exemption suppresses a definite mass rebuild on staging-nixos',
+    facts: {
+      base: 'staging-nixos',
+      maxRebuildCount: 1000,
+      onlyChangedFile: 'pkgs/os-specific/linux/kernel/common-config.nix',
+    },
+    expected: 'dismiss',
+  },
+  {
+    name: "kernel common-config exemption doesn't suppress a possible mass rebuild on release branch",
+    facts: {
+      base: 'release-26.05',
+      maxRebuildCount: 999,
+      onlyChangedFile: 'pkgs/os-specific/linux/kernel/common-config.nix',
+    },
+    expected: 'possible-mass-rebuild',
+  },
+  {
+    name: "kernel common-config exemption doesn't suppress a definite mass rebuild on master",
+    facts: {
+      base: 'master',
+      maxRebuildCount: 1000,
+      onlyChangedFile: 'pkgs/os-specific/linux/kernel/common-config.nix',
+    },
+    expected: 'mass-rebuild',
+  },
   {
     name: 'xanmod kernel exemption suppresses a possible mass rebuild',
     facts: {
diff --git a/ci/github-script/check-target-branch-policy.ts b/ci/github-script/check-target-branch-policy.ts
index bf1dc2215e3c..aabc2af1c8aa 100644
--- a/ci/github-script/check-target-branch-policy.ts
+++ b/ci/github-script/check-target-branch-policy.ts
@@ -62,6 +62,12 @@ export function evaluateTargetBranchPolicy({
     shouldCheckNixosRebuild,
   } = getTargetBranchPolicy({ base, head })
 
+  // https://github.com/NixOS/nixpkgs/pull/571141#issuecomment-6031098750
+  // kernel config should go to staging-nixos
+  const isExemptKernelConfig =
+    base.startsWith('staging-nixos') &&
+    onlyChangedFile === 'pkgs/os-specific/linux/kernel/common-config.nix'
+
   // https://github.com/NixOS/nixpkgs/pull/553786#issuecomment-5510286851
   // kernels-org should go to staging-nixos (or master) and staging-nixos-xx.xx (or release-xx.xx) when backported
   // https://github.com/NixOS/nixpkgs/pull/521157
@@ -86,6 +92,7 @@ export function evaluateTargetBranchPolicy({
 
   const isMassRebuild =
     maxRebuildCount >= 1000 &&
+    !isExemptKernelConfig &&
     !isExemptKernelUpdate &&
     !isExemptHomeAssistantUpdate
 
@@ -100,6 +107,7 @@ export function evaluateTargetBranchPolicy({
   const isPossibleMassRebuild =
     maxRebuildCount >= 500 &&
     !isMassRebuild &&
+    !isExemptKernelConfig &&
     !isExemptKernelUpdate &&
     !isExemptHomeAssistantUpdate
   if (
