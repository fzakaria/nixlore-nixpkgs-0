From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] formats.ini: allow duplicate sections
Date: Tue, 23 Dec 2025 21:54:07 +0000
Message-ID: <473681.patch.55c8105dc219@nixpkgs.nixlore.dev>
In-Reply-To: <473681@nixpkgs.nixlore.dev>
References: <473681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473681/commits/55c8105dc2191425dc39c07159409fb1eef17227
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See commit 61d639c104a8 for more details.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/pkgs-lib/formats.nix       | 25 +++++++++++++++++++----
 pkgs/pkgs-lib/tests/formats.nix | 35 +++++++++++++++++++++++++++++++++
 2 files changed, 56 insertions(+), 4 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 14ca988e9c49..e05fc0f606ef 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -266,12 +266,21 @@ optionalAttrs allowAliases aliases
             }
           else
             singleIniAtom;
-        iniSection =
+        singleIniSection =
           atom:
           attrsOf atom
           // {
             description = "section of an INI file (attrs of " + atom.description + ")";
           };
+        iniSection =
+          { atom, listsAsDuplicateSections }:
+          if listsAsDuplicateSections then
+            either (singleIniSection atom) (listOf (singleIniSection atom))
+            // {
+              description = (singleIniSection atom).description + " or a list of them for duplicate sections";
+            }
+          else
+            singleIniSection atom;
 
         maybeToList =
           listToValue:
@@ -285,6 +294,8 @@ optionalAttrs allowAliases aliases
           {
             # Represents lists as duplicate keys
             listsAsDuplicateKeys ? false,
+            # Represents lists as duplicate sections
+            listsAsDuplicateSections ? false,
             # Alternative to listsAsDuplicateKeys, converts list to non-list
             # listToValue :: [IniAtom] -> IniAtom
             listToValue ? null,
@@ -303,7 +314,9 @@ optionalAttrs allowAliases aliases
           in
           {
 
-            type = attrsOf (iniSection atom);
+            type = attrsOf (iniSection {
+              inherit atom listsAsDuplicateSections;
+            });
             lib.types.atom = atom;
 
             generate =
@@ -324,6 +337,8 @@ optionalAttrs allowAliases aliases
           {
             # Represents lists as duplicate keys
             listsAsDuplicateKeys ? false,
+            # Represents lists as duplicate sections
+            listsAsDuplicateSections ? false,
             # Alternative to listsAsDuplicateKeys, converts list to non-list
             # listToValue :: [IniAtom] -> IniAtom
             listToValue ? null,
@@ -344,12 +359,14 @@ optionalAttrs allowAliases aliases
             type = submodule {
               options = {
                 sections = mkOption rec {
-                  type = attrsOf (iniSection atom);
+                  type = attrsOf (iniSection {
+                    inherit atom listsAsDuplicateSections;
+                  });
                   default = { };
                   description = type.description;
                 };
                 globalSection = mkOption rec {
-                  type = iniSection atom;
+                  type = singleIniSection atom;
                   default = { };
                   description = "global " + type.description;
                 };
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index ccbda6b7086e..e1887e843a58 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -282,6 +282,41 @@ runBuildTests {
     '';
   };
 
+  iniDuplicateSectionsWithoutList = shouldFail {
+    format = formats.ini { };
+    input = {
+      foo = [
+        { bar = "baz"; }
+        { qux = "quux"; }
+      ];
+      corge = {
+        grault = "garply";
+      };
+    };
+  };
+
+  iniDuplicateSections = shouldPass {
+    format = formats.ini { listsAsDuplicateSections = true; };
+    input = {
+      foo = [
+        { bar = "baz"; }
+        { qux = "quux"; }
+      ];
+      corge = {
+        grault = "garply";
+      };
+    };
+    expected = ''
+      [corge]
+      grault=garply
+
+      [foo]
+      bar=baz
+      [foo]
+      qux=quux
+    '';
+  };
+
   iniListToValue = shouldPass {
     format = formats.ini {
       listToValue = lib.concatMapStringsSep ", " (lib.generators.mkValueStringDefault { });
