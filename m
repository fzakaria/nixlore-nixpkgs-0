From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.attrsets.concatMapAttrs: add test for handling duplicates
Date: Sun, 21 Jun 2026 22:35:40 +0000
Message-ID: <534062.patch.f3e6fa555f71@nixpkgs.nixlore.dev>
In-Reply-To: <534062@nixpkgs.nixlore.dev>
References: <534062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534062/commits/f3e6fa555f71f2a4c87e51d457a1eeabcde459a8
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 021a7eca25b8..6c254cae232b 100644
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
