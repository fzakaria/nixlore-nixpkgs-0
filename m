From: "Dwayne Crooks" <me@dwaynecrooks.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.strings: Fix the surprising behaviour of toSentenceCase
Date: Mon, 05 Jan 2026 17:01:40 +0000
Message-ID: <477214.patch.d8906a303b27@nixpkgs.nixlore.dev>
In-Reply-To: <477214@nixpkgs.nixlore.dev>
References: <477214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477214/commits/d8906a303b27b48c3cbdfb9f68b4443b9552235b
X-GitHub-Login: dwayne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The docs for the function says it converts the first character
of a string to upper-case so it was surprising to see the rest
of my string get modified.
---
 lib/strings.nix    | 5 ++++-
 lib/tests/misc.nix | 4 ++--
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index b2808b6693f4..ebf86e8da991 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1564,6 +1564,9 @@ rec {
     ```nix
     toSentenceCase "home"
     => "Home"
+
+    toSentenceCase "homeAwayFromHome"
+    => "HomeAwayFromHome"
     ```
 
     :::
@@ -1577,7 +1580,7 @@ rec {
           firstChar = substring 0 1 str;
           rest = substring 1 (stringLength str) str;
         in
-        addContextFrom str (toUpper firstChar + toLower rest)
+        addContextFrom str (toUpper firstChar + rest)
       );
 
   /**
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 6c1a8c54a547..8b3532c46dd9 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1083,8 +1083,8 @@ runTests {
   ];
 
   testToSentenceCase = {
-    expr = strings.toSentenceCase "hello world";
-    expected = "Hello world";
+    expr = strings.toSentenceCase "hello World";
+    expected = "Hello World";
   };
 
   testToSentenceCasePath = testingThrow (strings.toSentenceCase ./.);
