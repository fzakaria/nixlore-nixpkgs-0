From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/tests/misc: don't hardcode store directory
Date: Thu, 14 Aug 2025 16:29:02 +0000
Message-ID: <433729.patch.76a7b540835e@nixpkgs.nixlore.dev>
In-Reply-To: <433729@nixpkgs.nixlore.dev>
References: <433729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433729/commits/76a7b540835ef7a7aed2253c7c3e620a5379cfef
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 4c313931295c..b30ae32b2330 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -762,12 +762,8 @@ runTests {
   };
 
   testSplitStringsDerivation = {
-    expr = take 3 (strings.splitString "/" dummyDerivation);
-    expected = [
-      ""
-      "nix"
-      "store"
-    ];
+    expr = lib.dropEnd 1 (strings.splitString "/" dummyDerivation);
+    expected = strings.splitString "/" builtins.storeDir;
   };
 
   testSplitVersionSingle = {
