From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ci/github-script/bot: prevent ReDOS via commit subjects
Date: Mon, 07 Dec 2026 18:00:17 +0000
Message-ID: <598854.patch.d55a19d3cc8d@nixpkgs.nixlore.dev>
In-Reply-To: <598854@nixpkgs.nixlore.dev>
References: <598854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598854/commits/d55a19d3cc8da09d50342289cbf967a4249e8781
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anthropic reported an issue in this code. (Report ANT-2026-R9D95FGT).

The report was actually correct (although it said it was medium-severity, which is delusional).
Congrats to Claude, I guess.

(cherry picked from commit 90778d58f24b8c5d8396f4646c3beb3b1af67971)
---
 ci/github-script/bot.ts | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/ci/github-script/bot.ts b/ci/github-script/bot.ts
index b4b4a2b7aa31..c4f2f5a1b935 100644
--- a/ci/github-script/bot.ts
+++ b/ci/github-script/bot.ts
@@ -444,8 +444,12 @@ export default async ({
       // Exclude NixOS module commits like "nixos/ncps: types.str -> types.path"
       const updatePackagePattern =
         /^(?<!nixos\/)\S+: [\w.-]*\d[\w.-]* (->|→) [\w.-]*\d[\w.-]*$/
-      const commitsIndicateUpdate = commitSubjects.some((msg) =>
-        updatePackagePattern.test(msg),
+      const commitsIndicateUpdate = commitSubjects.some(
+        (msg) =>
+          // Prevent ReDOS by only testing subjects that are a semi-reasonable length.
+          // People shouldn't write subjects longer than 200 characters;
+          // if they do, they can live without the label.
+          msg.length <= 200 && updatePackagePattern.test(msg),
       )
       evalLabels['8.has: package (update)'] = commitsIndicateUpdate
 
