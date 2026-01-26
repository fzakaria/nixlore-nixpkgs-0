From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/github-script/bot: refine regexes
Date: Mon, 26 Jan 2026 12:43:06 +0000
Message-ID: <483993.patch.d55bc207cc12@nixpkgs.nixlore.dev>
In-Reply-To: <483993@nixpkgs.nixlore.dev>
References: <483993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483993/commits/d55bc207cc12a668d8dcd9ff76d37accd4479775
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 31876b4580eac2e782bf782e153b745c06464cf7)
---
 ci/github-script/bot.js | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index 19e478f16861..efb0b1e0a11c 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -338,7 +338,7 @@ module.exports = async ({ github, context, core, dry }) => {
 
       // Label new package PRs: "packagename: init at X.Y.Z"
       // Exclude NixOS module commits like "nixos/timekpr: init at 0.5.8"
-      const newPackagePattern = /(?<!nixos\/\S+): init at\b/
+      const newPackagePattern = /^(?<!nixos\/)\S+: init at\b/
       const hasNewPackages = changedPaths.attrdiff?.added?.length > 0
       const commitsIndicateNewPackage = commitSubjects.some((msg) =>
         newPackagePattern.test(msg),
@@ -349,7 +349,8 @@ module.exports = async ({ github, context, core, dry }) => {
       // Label package update PRs: "packagename: X.Y.Z -> A.B.C"
       // Matches versions like: 1.2.3, 0-unstable-2024-01-15, 1.3rc1, alpha, unstable
       // Exclude NixOS module commits like "nixos/ncps: types.str -> types.path"
-      const updatePackagePattern = /(?<!nixos\/\S+): [\w.-]+ (->|→) [\w.-]+/
+      const updatePackagePattern =
+        /^(?<!nixos\/)\S+: [\w.-]*\d[\w.-]* (->|→) [\w.-]*\d[\w.-]*$/
       const commitsIndicateUpdate = commitSubjects.some((msg) =>
         updatePackagePattern.test(msg),
       )
