From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.generators.toINI: allow duplicate sections
Date: Tue, 23 Dec 2025 21:54:06 +0000
Message-ID: <473681.patch.61d639c104a8@nixpkgs.nixlore.dev>
In-Reply-To: <473681@nixpkgs.nixlore.dev>
References: <473681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473681/commits/61d639c104a8cd68188326bc9b95d188e5dbca85
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With these changes we can generate an INI string with sections that have
duplicate names by putting the attributes for a section in a list:
```
lib.generators.toINI { listsAsDuplicateSections = true; } {
  foo = [
    { bar = "baz"; }
    { bar = "qux"; }
  ];
}

> [foo]
> bar=baz
> [foo]
> bar=qux
```

This is quite useful for Weston, which requires every launcher to be in
their own section in the `weston.ini` file:
https://man.archlinux.org/man/weston.ini.5.html#LAUNCHER_SECTION

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 lib/generators.nix | 30 +++++++++++++++++++++++++-----
 lib/tests/misc.nix | 21 +++++++++++++++++++++
 2 files changed, 46 insertions(+), 5 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 764175d626d2..81d46bb6da6f 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -216,6 +216,9 @@ rec {
     : listsAsDuplicateKeys (optional, default: `false`)
       : allow lists as values for duplicate keys
 
+    : listsAsDuplicateSections (optional, default: `false`)
+      : allow lists as values for duplicate sections
+
     # Examples
     :::{.example}
     ## `lib.generators.toINI` usage example
@@ -246,6 +249,7 @@ rec {
       mkSectionName ? (name: escape [ "[" "]" ] name),
       mkKeyValue ? mkKeyValueDefault { } "=",
       listsAsDuplicateKeys ? false,
+      listsAsDuplicateSections ? false,
     }:
     attrsOfAttrs:
     let
@@ -255,10 +259,15 @@ rec {
         concatStringsSep sep (mapAttrsToList mapFn attrs);
       mkSection =
         sectName: sectValues:
-        ''
-          [${mkSectionName sectName}]
-        ''
-        + toKeyValue { inherit mkKeyValue listsAsDuplicateKeys; } sectValues;
+        concatStringsSep "" (
+          map (
+            attrList:
+            ''
+              [${mkSectionName sectName}]
+            ''
+            + toKeyValue { inherit mkKeyValue listsAsDuplicateKeys; } attrList
+          ) (if listsAsDuplicateSections && isList sectValues then sectValues else [ sectValues ])
+        );
     in
     # map input to ini sections
     mapAttrsToStringsSep "\n" mkSection attrsOfAttrs;
@@ -281,6 +290,9 @@ rec {
     : listsAsDuplicateKeys (optional, default: `false`)
       : allow lists as values for duplicate keys
 
+    : listsAsDuplicateSections (optional, default: `false`)
+      : allow lists as values for duplicate sections
+
     2\. Structured function argument
 
     : globalSection (required)
@@ -329,6 +341,7 @@ rec {
       mkSectionName ? (name: escape [ "[" "]" ] name),
       mkKeyValue ? mkKeyValueDefault { } "=",
       listsAsDuplicateKeys ? false,
+      listsAsDuplicateSections ? false,
     }:
     {
       globalSection,
@@ -340,7 +353,14 @@ rec {
       else
         (toKeyValue { inherit mkKeyValue listsAsDuplicateKeys; } globalSection) + "\n"
     )
-    + (toINI { inherit mkSectionName mkKeyValue listsAsDuplicateKeys; } sections);
+    + (toINI {
+      inherit
+        mkSectionName
+        mkKeyValue
+        listsAsDuplicateKeys
+        listsAsDuplicateSections
+        ;
+    } sections);
 
   /**
     Generate a git-config file from an attrset.
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 1d4f33125ff3..5706f59fe1da 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2577,6 +2577,27 @@ runTests {
     '';
   };
 
+  testToINIDuplicateSections = {
+    expr = generators.toINI { listsAsDuplicateSections = true; } {
+      foo = [
+        { bar = "baz"; }
+        { bar = "qux"; }
+      ];
+      quux = {
+        corge = true;
+      };
+    };
+    expected = ''
+      [foo]
+      bar=baz
+      [foo]
+      bar=qux
+
+      [quux]
+      corge=true
+    '';
+  };
+
   testToINIDefaultEscapes = {
     expr = generators.toINI { } {
       "no [ and ] allowed unescaped" = {
