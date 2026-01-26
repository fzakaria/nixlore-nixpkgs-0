From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ci/github-script/bot: only look at commit subject when deciding if a package is new/updated
Date: Mon, 26 Jan 2026 12:43:05 +0000
Message-ID: <483993.patch.685d3e87e991@nixpkgs.nixlore.dev>
In-Reply-To: <483993@nixpkgs.nixlore.dev>
References: <483993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483993/commits/685d3e87e9917b4d3c6587bdffad1a092251fd2a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c717c98bc83e34233c493c6d65fc73e9756d4a22)
---
 ci/github-script/bot.js | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/ci/github-script/bot.js b/ci/github-script/bot.js
index b3c3af8ec389..19e478f16861 100644
--- a/ci/github-script/bot.js
+++ b/ci/github-script/bot.js
@@ -332,13 +332,15 @@ module.exports = async ({ github, context, core, dry }) => {
         pull_number,
         per_page: 100,
       })
-      const commitMessages = prCommits.map((c) => c.commit.message)
+      const commitSubjects = prCommits.map(
+        (c) => c.commit.message.split('\n')[0],
+      )
 
       // Label new package PRs: "packagename: init at X.Y.Z"
       // Exclude NixOS module commits like "nixos/timekpr: init at 0.5.8"
       const newPackagePattern = /(?<!nixos\/\S+): init at\b/
       const hasNewPackages = changedPaths.attrdiff?.added?.length > 0
-      const commitsIndicateNewPackage = commitMessages.some((msg) =>
+      const commitsIndicateNewPackage = commitSubjects.some((msg) =>
         newPackagePattern.test(msg),
       )
       evalLabels['8.has: package (new)'] =
@@ -348,7 +350,7 @@ module.exports = async ({ github, context, core, dry }) => {
       // Matches versions like: 1.2.3, 0-unstable-2024-01-15, 1.3rc1, alpha, unstable
       // Exclude NixOS module commits like "nixos/ncps: types.str -> types.path"
       const updatePackagePattern = /(?<!nixos\/\S+): [\w.-]+ (->|→) [\w.-]+/
-      const commitsIndicateUpdate = commitMessages.some((msg) =>
+      const commitsIndicateUpdate = commitSubjects.some((msg) =>
         updatePackagePattern.test(msg),
       )
       evalLabels['8.has: package (update)'] = commitsIndicateUpdate
