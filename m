From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] nix-gitignore: use lib.stringToCharacters
Date: Fri, 18 Sep 2026 18:58:42 +0000
Message-ID: <564688.patch.6a074f811430@nixpkgs.nixlore.dev>
In-Reply-To: <564688@nixpkgs.nixlore.dev>
References: <564688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564688/commits/6a074f8114306787fa1a8fc1542fc409720967a9
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/nix-gitignore/default.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/build-support/nix-gitignore/default.nix b/pkgs/build-support/nix-gitignore/default.nix
index 67c6b52d4059..46d30b426857 100644
--- a/pkgs/build-support/nix-gitignore/default.nix
+++ b/pkgs/build-support/nix-gitignore/default.nix
@@ -17,15 +17,13 @@ let
     head
     isList
     length
-    optionals
     optionalString
     pathExists
     readFile
     removePrefix
     replaceStrings
-    stringLength
+    stringToCharacters
     sub
-    substring
     toList
     trace
     ;
@@ -88,19 +86,11 @@ rec {
         let
           special = "^$.+{}()";
           escs = "\\*?";
-          splitString =
-            let
-              recurse =
-                str:
-                [ (substring 0 1 str) ] ++ (optionals (str != "") (recurse (substring 1 (stringLength str) str)));
-            in
-            str: recurse str;
-          chars = s: filter (c: c != "" && !isList c) (splitString s);
-          escape = s: map (c: "\\" + c) (chars s);
+          escape = s: map (c: "\\" + c) (stringToCharacters s);
         in
         replaceStrings
           (
-            (chars special)
+            (stringToCharacters special)
             ++ (escape escs)
             ++ [
               "**/"
