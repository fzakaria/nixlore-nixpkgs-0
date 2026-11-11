From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script: increase rebuild limit for home-assistant updates
Date: Wed, 11 Nov 2026 23:35:41 +0000
Message-ID: <586969.patch.ca57e4bbde53@nixpkgs.nixlore.dev>
In-Reply-To: <586969@nixpkgs.nixlore.dev>
References: <586969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586969/commits/ca57e4bbde536acbe7631baf94c3cea39c96dc72
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6bd1b22762fa5bd43598889df989db2df09eb25c)
---
 ci/github-script/check-target-branch-policy.test.ts | 8 ++++----
 ci/github-script/check-target-branch-policy.ts      | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/ci/github-script/check-target-branch-policy.test.ts b/ci/github-script/check-target-branch-policy.test.ts
index 3ad81890b837..02069a9f195d 100644
--- a/ci/github-script/check-target-branch-policy.test.ts
+++ b/ci/github-script/check-target-branch-policy.test.ts
@@ -248,20 +248,20 @@ const cases: Array<{
     name: 'Home Assistant exemption suppresses a mass rebuild',
     facts: {
       head: 'wip-home-assistant',
-      maxRebuildCount: 1500,
+      maxRebuildCount: 2500,
     },
     expected: 'dismiss',
   },
   {
-    name: 'does not exempt a Home Assistant update above 1500 rebuilds',
-    facts: { head: 'wip-home-assistant', maxRebuildCount: 1501 },
+    name: 'does not exempt a Home Assistant update above 2500 rebuilds',
+    facts: { head: 'wip-home-assistant', maxRebuildCount: 2501 },
     expected: 'mass-rebuild',
   },
   {
     name: 'Home Assistant exemption does not suppress a NixOS test rebuild',
     facts: {
       head: 'wip-home-assistant',
-      maxRebuildCount: 1500,
+      maxRebuildCount: 2500,
       rebuildsAllTests: true,
     },
     expected: 'nixos-rebuild',
diff --git a/ci/github-script/check-target-branch-policy.ts b/ci/github-script/check-target-branch-policy.ts
index aabc2af1c8aa..fa74c0489b54 100644
--- a/ci/github-script/check-target-branch-policy.ts
+++ b/ci/github-script/check-target-branch-policy.ts
@@ -78,7 +78,7 @@ export function evaluateTargetBranchPolicy({
 
   // https://github.com/NixOS/nixpkgs/pull/483194#issuecomment-3793393218
   const isExemptHomeAssistantUpdate =
-    maxRebuildCount <= 1500 && head === 'wip-home-assistant'
+    maxRebuildCount <= 2500 && head === 'wip-home-assistant'
 
   const details = {
     isExemptKernelUpdate,
