From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ci(bot): auto-label package updates with '8.has: package (update)'
Date: Wed, 21 Jan 2026 23:52:46 +0000
Message-ID: <482478.patch.bf5645a0edff@nixpkgs.nixlore.dev>
In-Reply-To: <482478@nixpkgs.nixlore.dev>
References: <482478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482478/commits/bf5645a0edffd6d7bfe8048a023b8255427cdb71
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checks all PR commit messages for version update pattern
like 'packagename: X.Y.Z -> A.B.C'.

Matches: 1.2.3, 0-unstable-2024-01-15, 1.3rc1, alpha, unstable
---
 ci/github-script/bot.js | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index ba53aded5e37..b3c3af8ec389 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -344,6 +344,15 @@ module.exports = async ({ github, context, core, dry }) => {
       evalLabels['8.has: package (new)'] =
         hasNewPackages && commitsIndicateNewPackage
 
+      // Label package update PRs: "packagename: X.Y.Z -> A.B.C"
+      // Matches versions like: 1.2.3, 0-unstable-2024-01-15, 1.3rc1, alpha, unstable
+      // Exclude NixOS module commits like "nixos/ncps: types.str -> types.path"
+      const updatePackagePattern = /(?<!nixos\/\S+): [\w.-]+ (->|→) [\w.-]+/
+      const commitsIndicateUpdate = commitMessages.some((msg) =>
+        updatePackagePattern.test(msg),
+      )
+      evalLabels['8.has: package (update)'] = commitsIndicateUpdate
+
       // TODO: Get "changed packages" information from list of changed by-name files
       // in addition to just the Eval results, to make this work for these packages
       // when Eval results have expired as well.
