From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ci/github-script/check-target-branch: add type for changed-paths.json
Date: Mon, 26 Jan 2026 23:21:55 +0000
Message-ID: <484208.patch.89ec5e11ced4@nixpkgs.nixlore.dev>
In-Reply-To: <484208@nixpkgs.nixlore.dev>
References: <484208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484208/commits/89ec5e11ced4b53068669b7609b3b7421db63701
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 99c1a35b73f9d7463d4be672a1e9b749b45c7b48)
---
 ci/github-script/check-target-branch.js | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/ci/github-script/check-target-branch.js b/ci/github-script/check-target-branch.js
index 653287ce6561..f17953b7ce8c 100644
--- a/ci/github-script/check-target-branch.js
+++ b/ci/github-script/check-target-branch.js
@@ -18,6 +18,19 @@ const reviewKey = 'check-target-branch'
  * }} CheckTargetBranchProps
  */
 async function checkTargetBranch({ github, context, core, dry }) {
+  /**
+   * @type {{
+   *  attrdiff: {
+   *   added: string[],
+   *   changed: string[],
+   *   removed: string[],
+   *  },
+   *  labels: Record<string, boolean>,
+   *  rebuildCountByKernel: Record<string, number>,
+   *  rebuildsByKernel: Record<string, string[]>,
+   *  rebuildsByPlatform: Record<string, string[]>,
+   * }}
+   */
   const changed = JSON.parse(
     await readFile('comparison/changed-paths.json', 'utf-8'),
   )
