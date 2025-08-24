From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lib.attrsets.genAttrs': document and test attrName collision
Date: Sun, 24 Aug 2025 10:35:37 +0000
Message-ID: <436434.patch.301abe827ba5@nixpkgs.nixlore.dev>
In-Reply-To: <436434@nixpkgs.nixlore.dev>
References: <436434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436434/commits/301abe827ba52513bd7676cd521a88ea3f9facfa
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 4 ++++
 lib/tests/misc.nix | 7 +++++++
 2 files changed, 11 insertions(+)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index f97e700f7113..9a746da1aee9 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1221,6 +1221,10 @@ rec {
   /**
     Like `genAttrs`, but allows the name of each attribute to be specified in addition to the value.
     The applied function should return both the new name and value as a `nameValuePair`.
+    ::: {.warning}
+    In case of attribute name collision the first entry determines the value,
+    all subsequent conflicting entries for the same name are silently ignored.
+    :::
 
     # Inputs
 
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 1509846622e7..1db56513c97d 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1961,6 +1961,13 @@ runTests {
       x_foo = "y_baz";
     };
   };
+  testGenAttrs'ConflictingName = {
+    # c.f. warning of genAttrs'
+    expr = attrsets.genAttrs' [ "foo" "bar" "baz" ] (s: nameValuePair "foo" s);
+    expected = {
+      foo = "foo";
+    };
+  };
 
   testConcatMapAttrs = {
     expr =
