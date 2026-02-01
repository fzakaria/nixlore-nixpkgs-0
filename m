From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] ci/supportedBranches: replace deprecated module.parent
Date: Sun, 01 Feb 2026 05:29:46 +0000
Message-ID: <485846.patch.7dca143bebf3@nixpkgs.nixlore.dev>
In-Reply-To: <485846@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846/commits/7dca143bebf3f7b7258915318f64632b90dd5431
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

module.parent has been deprecated since Node.js 14. Use the modern
require.main === module pattern instead. Found by TypeScript.
---
 ci/supportedBranches.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/ci/supportedBranches.js b/ci/supportedBranches.js
index 2f4bf5abfb40..ebccc769a876 100755
--- a/ci/supportedBranches.js
+++ b/ci/supportedBranches.js
@@ -47,7 +47,7 @@ function classify(branch) {
 module.exports = { classify, split }
 
 // If called directly via CLI, runs the following tests:
-if (!module.parent) {
+if (require.main === module) {
   console.log('split(branch)')
   function testSplit(branch) {
     console.log(branch, split(branch))
