From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/github-script/check-target-branch: fix kernel exemption logic
Date: Sat, 07 Feb 2026 00:20:43 +0000
Message-ID: <487804.patch.6315beae0c31@nixpkgs.nixlore.dev>
In-Reply-To: <487804@nixpkgs.nixlore.dev>
References: <487804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487804/commits/6315beae0c316287126702968d1d633193a3a56b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Erroneously failed to exempt because I left out an if condition.

(cherry picked from commit e3f053a65da0356f3c84b218e41830f003834e76)
---
 ci/github-script/check-target-branch.js | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/ci/github-script/check-target-branch.js b/ci/github-script/check-target-branch.js
index 47e36b9cb3f6..46101adcf200 100644
--- a/ci/github-script/check-target-branch.js
+++ b/ci/github-script/check-target-branch.js
@@ -122,7 +122,11 @@ async function checkTargetBranch({ github, context, core, dry }) {
     ].join('\n'),
   )
 
-  if (maxRebuildCount >= 1000 && !isExemptHomeAssistantUpdate) {
+  if (
+    maxRebuildCount >= 1000 &&
+    !isExemptHomeAssistantUpdate &&
+    !isExemptKernelUpdate
+  ) {
     const desiredBranch =
       base === 'master' ? 'staging' : `staging-${split(base).version}`
     const body = [
