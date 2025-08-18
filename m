From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] lib/tests/misc: don't hardcode store directory
Date: Mon, 18 Aug 2025 16:43:20 +0000
Message-ID: <434761.patch.0e04293d5926@nixpkgs.nixlore.dev>
In-Reply-To: <434761@nixpkgs.nixlore.dev>
References: <434761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434761/commits/0e04293d5926d91ca6d1855446901698fe26891b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 76a7b540835ef7a7aed2253c7c3e620a5379cfef)
---
 lib/tests/misc.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 0d6aa2c879e6..2692ffd4ba26 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -787,12 +787,8 @@ runTests {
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
