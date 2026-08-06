From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats.yaml_1_1,formats.yaml_1_2: add tags option
Date: Thu, 06 Aug 2026 23:44:54 +0000
Message-ID: <550042.patch.a55050b6a4a9@nixpkgs.nixlore.dev>
In-Reply-To: <550042@nixpkgs.nixlore.dev>
References: <550042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550042/commits/a55050b6a4a924e874fe8da52d6c13b887e12859
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the `tags` option is set to `true`, the formatters will translate
singleton attrsets with a key starting with '!' into a YAML tag.

```nix
let format = formats.yaml_1_1 { tags = true; };
in  generate {test = {"!foo" = { bar = { "!quux" = "baz"; }; }; }; };
```

```yaml
%YAML 1.1
---
test: !foo
  bar: !quux baz
```
---
 .../development/settings-options.section.md   | 13 ++++--
 pkgs/pkgs-lib/formats.nix                     | 12 ++++--
 pkgs/pkgs-lib/tests/formats.nix               | 40 +++++++++++++++++++
 3 files changed, 58 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index 3b03a087e834..b59c337565ee 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -291,10 +291,17 @@ have a predefined type and string generator already declared under
     and returning a set with JSON-specific attributes `type` and
     `generate` as specified [below](#pkgs-formats-result).
 
-`pkgs.formats.yaml` { }
+`pkgs.formats.yaml` { *`tags`* ? false }
 
-:   A function taking an empty attribute set (for future extensibility)
-    and returning a set with YAML-specific attributes `type` and
+:   A function taking an attribute set with values
+
+    `tags`
+
+    :   A boolean for controlling whether YAML tags can be generated.
+        If set, attribute sets with a single key that starts with a "!"
+        will be interpreted as a YAML tag.
+
+    It returns a set with YAML-specific attributes `type` and
     `generate` as specified [below](#pkgs-formats-result).
 
 `pkgs.formats.ini` { *`listsAsDuplicateKeys`* ? false, *`listToValue`* ? null, \.\.\. }
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 71b22076e0e5..e6fdfff69f21 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -162,7 +162,9 @@ optionalAttrs allowAliases aliases
   yaml = yaml_1_1;
 
   yaml_1_1 =
-    { }:
+    {
+      tags ? false,
+    }:
     {
       generate =
         name: value:
@@ -176,7 +178,7 @@ optionalAttrs allowAliases aliases
               __structuredAttrs = true;
             }
             ''
-              remarshal --from json --to yaml-1.1 ${
+              remarshal --from json --to yaml-1.1${lib.optionalString tags " --yaml-tags"} ${
                 # attributes with null values are omitted from the JSON with structured attrs
                 # yaml_1_1Null test keeps this in check
                 if value == null then ''<(echo "null")'' else ''--unwrap value "$NIX_ATTRS_JSON_FILE"''
@@ -189,7 +191,9 @@ optionalAttrs allowAliases aliases
     };
 
   yaml_1_2 =
-    { }:
+    {
+      tags ? false,
+    }:
     {
       generate =
         name: value:
@@ -203,7 +207,7 @@ optionalAttrs allowAliases aliases
               __structuredAttrs = true;
             }
             ''
-              json2yaml ${
+              json2yaml${lib.optionalString tags " --yaml-tags"} ${
                 # attributes with null values are omitted from the JSON with structured attrs
                 # yaml_1_2Null test keeps this in check
                 if value == null then ''<(echo "null")'' else ''--unwrap value "$NIX_ATTRS_JSON_FILE"''
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index 80f34ab047a4..ed94634d7fa4 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -240,6 +240,46 @@ runBuildTests {
     '';
   };
 
+  yaml_1_1Tags = shouldPass {
+    format = formats.yaml_1_1 { tags = true; };
+    input = {
+      tag1 = {
+        "!mytag" = {
+          k1 = "v1";
+        };
+      };
+      tag2 = {
+        "!anothertag" = true;
+      };
+    };
+    expected = ''
+      %YAML 1.1
+      ---
+      tag1: !mytag
+        k1: v1
+      tag2: !anothertag true
+    '';
+  };
+
+  yaml_1_2Tags = shouldPass {
+    format = formats.yaml_1_2 { tags = true; };
+    input = {
+      tag1 = {
+        "!mytag" = {
+          k1 = "v1";
+        };
+      };
+      tag2 = {
+        "!anothertag" = true;
+      };
+    };
+    expected = ''
+      tag1: !mytag
+        k1: v1
+      tag2: !anothertag true
+    '';
+  };
+
   iniAtoms = shouldPass {
     format = formats.ini { };
     input = {
