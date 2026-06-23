From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.attrsets.concatMapAttrs: add test for handling duplicates
Date: Tue, 23 Jun 2026 15:27:16 +0000
Message-ID: <534623.patch.23b3177402df@nixpkgs.nixlore.dev>
In-Reply-To: <534623@nixpkgs.nixlore.dev>
References: <534623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534623/commits/23b3177402dfc0ed8228bf9f5fecd1672d5f7ec3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3e6fa555f71f2a4c87e51d457a1eeabcde459a8)
---
 lib/tests/misc.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e2872dcafce9..eeba768a902f 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2164,6 +2164,21 @@ runTests {
     };
   };
 
+  testConcatMapAttrsDuplicates = {
+    expr =
+      concatMapAttrs
+        (name: value: {
+          final = value;
+        })
+        {
+          a = 1;
+          b = 2;
+        };
+    expected = {
+      final = 2;
+    };
+  };
+
   testFilterAttrs = {
     expr = filterAttrs (n: v: n != "a" && (v.hello or false) == true) {
       a.hello = true;
