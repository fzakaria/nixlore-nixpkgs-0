From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib/generators: add mkPlistData
Date: Sun, 10 May 2026 11:28:47 +0000
Message-ID: <518660.patch.59248fd0072e@nixpkgs.nixlore.dev>
In-Reply-To: <518660@nixpkgs.nixlore.dev>
References: <518660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518660/commits/59248fd0072ec39a3708b7eaf46b4980c0385676
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix                            | 27 +++++++++++++++++++
 lib/tests/misc.nix                            |  2 ++
 .../test-to-plist-escaped-expected.plist      |  2 ++
 .../test-to-plist-unescaped-expected.plist    |  2 ++
 4 files changed, 33 insertions(+)

diff --git a/lib/generators.nix b/lib/generators.nix
index 7b53d3912822..1022df2c709a 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -614,6 +614,10 @@ rec {
   /**
     Translate a simple Nix expression to [Plist notation](https://en.wikipedia.org/wiki/Property_list).
 
+    Binary data can be represented by wrapping a base64-encoded
+    string with `mkPlistData`; `toPlist` emits these as `<data>`
+    elements.
+
     # Inputs
 
     Structured function argument
@@ -642,6 +646,8 @@ rec {
           str ind x
         else if isList x then
           list ind x
+        else if x ? _type && x._type == "plistData" then
+          data ind x.base64
         else if isAttrs x then
           attrs ind x
         else if isPath x then
@@ -660,6 +666,7 @@ rec {
       str = ind: x: literal ind "<string>${maybeEscapeXML x}</string>";
       key = ind: x: literal ind "<key>${maybeEscapeXML x}</key>";
       float = ind: x: literal ind "<real>${toString x}</real>";
+      data = ind: x: literal ind "<data>${x}</data>";
 
       indent = ind: expr "\t${ind}";
 
@@ -886,6 +893,26 @@ rec {
     _type = "lua-inline";
     inherit expr;
   };
+
+  /**
+    Mark a string as base64-encoded binary data to be emitted inside a `<data>` tag by `toPlist`.
+
+    # Inputs
+
+    `base64`
+
+    : 1\. Function argument
+
+    # Type
+
+    ```
+    mkPlistData :: String -> { _type = "plistData"; base64 :: String; }
+    ```
+  */
+  mkPlistData = base64: {
+    _type = "plistData";
+    inherit base64;
+  };
 }
 // {
   /**
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e2872dcafce9..47386ea23264 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2946,6 +2946,7 @@ runTests {
           int = 42;
           float = 0.1337;
           bool = true;
+          data = generators.mkPlistData "SGVsbG8gV29ybGQ=";
           emptystring = "";
           string = "fn\${o}\"r\\d";
           newlinestring = "\n";
@@ -2978,6 +2979,7 @@ runTests {
           int = 42;
           float = 0.1337;
           bool = true;
+          data = generators.mkPlistData "SGVsbG8gV29ybGQ=";
           emptystring = "";
           string = "fn\${o}\"r\\d";
           newlinestring = "\n";
diff --git a/lib/tests/test-to-plist-escaped-expected.plist b/lib/tests/test-to-plist-escaped-expected.plist
index 6ccf05aecc43..7b249295d9e4 100644
--- a/lib/tests/test-to-plist-escaped-expected.plist
+++ b/lib/tests/test-to-plist-escaped-expected.plist
@@ -13,6 +13,8 @@
 			</dict>
 			<key>bool</key>
 			<true/>
+			<key>data</key>
+			<data>SGVsbG8gV29ybGQ=</data>
 			<key>emptyattrs</key>
 			<dict>
 
diff --git a/lib/tests/test-to-plist-unescaped-expected.plist b/lib/tests/test-to-plist-unescaped-expected.plist
index ea8d95699f73..cf5290a01b2a 100644
--- a/lib/tests/test-to-plist-unescaped-expected.plist
+++ b/lib/tests/test-to-plist-unescaped-expected.plist
@@ -13,6 +13,8 @@
 			</dict>
 			<key>bool</key>
 			<true/>
+			<key>data</key>
+			<data>SGVsbG8gV29ybGQ=</data>
 			<key>emptyattrs</key>
 			<dict>
 
