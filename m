From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/tests/misc: add toCamelCase edge cases
Date: Sun, 11 Oct 2026 02:59:15 +0000
Message-ID: <572672.patch.c75ef6534ec5@nixpkgs.nixlore.dev>
In-Reply-To: <572672@nixpkgs.nixlore.dev>
References: <572672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572672/commits/c75ef6534ec52d8b497d05216471f5229ce85d49
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 643c3b0b8a25..907059b8da4f 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1174,8 +1174,41 @@ runTests {
     expected = "helloWorld";
   };
 
+  testToCamelCaseMultipleCapitals = {
+    expr = strings.toCamelCase "helloWORld";
+    expected = "helloWorld";
+  };
+
+  testToCamelCaseMultipleSeparators = {
+    expr = strings.toCamelCase "hello--_  _world";
+    expected = "helloWorld";
+  };
+
+  testToCamelCaseSeparatorCapitals = {
+    expr = strings.toCamelCase "hello-WORld";
+    expected = "helloWorld";
+  };
+
   testToCamelCasePath = testingThrow (strings.toCamelCase ./.);
 
+  # the remaining toCamelCase tests are for weird / buggy behavior. this may not
+  # be _good_ behavior, but we shouldn't change it by accident
+  testToCamelCaseStartCapitals = {
+    expr = strings.toCamelCase "HELLOworld";
+    expected = "helloworld";
+  };
+
+  # also weird behavior
+  testToCamelCaseStartSeparator = {
+    expr = strings.toCamelCase " helloworld";
+    expected = "Helloworld";
+  };
+
+  testToCamelCaseCapitalsSeparator = {
+    expr = strings.toCamelCase "hellO-world";
+    expected = "hellOWorld";
+  };
+
   testToInt = testAllTrue [
     # Naive
     (123 == toInt "123")
