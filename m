From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] pandoc-acro: migrate to by-name
Date: Tue, 09 Jun 2026 00:00:53 +0000
Message-ID: <529707.patch.a16f56cfc720@nixpkgs.nixlore.dev>
In-Reply-To: <529707@nixpkgs.nixlore.dev>
References: <529707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529707/commits/a16f56cfc72087bbca4d896fe936419da2873ec4
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-acro/package.nix | 69 +++++++++++++++++++++++++
 pkgs/tools/misc/pandoc-acro/default.nix | 69 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 69 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-acro/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-acro/default.nix

diff --git a/pkgs/by-name/pa/pandoc-acro/package.nix b/pkgs/by-name/pa/pandoc-acro/package.nix
new file mode 100644
index 000000000000..73b6c937ff55
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-acro/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  pandoc,
+  pandoc-acro,
+  texliveTeTeX,
+  runCommand,
+}:
+
+let
+  pname = "pandoc-acro";
+  version = "0.10.1";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-JMfSQXX+BCGdFQYPFB+r08WRnhT3aXfnBNINROxCUA0=";
+  };
+in
+python3Packages.buildPythonApplication {
+  format = "setuptools";
+  inherit pname version src;
+
+  propagatedBuildInputs = with python3Packages; [
+    pandocfilters
+    panflute
+  ];
+
+  # Something in the tests does not typecheck, but the tool works well.
+  doCheck = false;
+
+  passthru.tests.example-doc =
+    let
+      env = {
+        nativeBuildInputs = [
+          pandoc
+          pandoc-acro
+          (texliveTeTeX.withPackages (
+            ps: with ps; [
+              acro
+              translations
+            ]
+          ))
+        ];
+      };
+    in
+    runCommand "pandoc-acro-example-docs" env ''
+      set -euo pipefail
+      exampleFile="${pname}-${version}/tests/example.md"
+      metadataFile="${pname}-${version}/tests/metadata.yaml"
+      tar --extract "--file=${src}" "$exampleFile" "$metadataFile"
+      mkdir $out
+
+      pandoc -F pandoc-acro "$exampleFile" "--metadata-file=$metadataFile" \
+        -T pdf -o $out/example.pdf
+      pandoc -F pandoc-acro  "$exampleFile" "--metadata-file=$metadataFile" \
+        -T txt -o $out/example.txt
+
+      ! grep -q "\+afaik" $out/example.txt
+    '';
+
+  meta = {
+    homepage = "https://pypi.org/project/pandoc-acro/";
+    description = "Pandoc filter which manages acronyms in Pandoc flavored Markdown sources";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ tfc ];
+    mainProgram = "pandoc-acro";
+  };
+}
diff --git a/pkgs/tools/misc/pandoc-acro/default.nix b/pkgs/tools/misc/pandoc-acro/default.nix
deleted file mode 100644
index 73b6c937ff55..000000000000
--- a/pkgs/tools/misc/pandoc-acro/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-  pandoc,
-  pandoc-acro,
-  texliveTeTeX,
-  runCommand,
-}:
-
-let
-  pname = "pandoc-acro";
-  version = "0.10.1";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-JMfSQXX+BCGdFQYPFB+r08WRnhT3aXfnBNINROxCUA0=";
-  };
-in
-python3Packages.buildPythonApplication {
-  format = "setuptools";
-  inherit pname version src;
-
-  propagatedBuildInputs = with python3Packages; [
-    pandocfilters
-    panflute
-  ];
-
-  # Something in the tests does not typecheck, but the tool works well.
-  doCheck = false;
-
-  passthru.tests.example-doc =
-    let
-      env = {
-        nativeBuildInputs = [
-          pandoc
-          pandoc-acro
-          (texliveTeTeX.withPackages (
-            ps: with ps; [
-              acro
-              translations
-            ]
-          ))
-        ];
-      };
-    in
-    runCommand "pandoc-acro-example-docs" env ''
-      set -euo pipefail
-      exampleFile="${pname}-${version}/tests/example.md"
-      metadataFile="${pname}-${version}/tests/metadata.yaml"
-      tar --extract "--file=${src}" "$exampleFile" "$metadataFile"
-      mkdir $out
-
-      pandoc -F pandoc-acro "$exampleFile" "--metadata-file=$metadataFile" \
-        -T pdf -o $out/example.pdf
-      pandoc -F pandoc-acro  "$exampleFile" "--metadata-file=$metadataFile" \
-        -T txt -o $out/example.txt
-
-      ! grep -q "\+afaik" $out/example.txt
-    '';
-
-  meta = {
-    homepage = "https://pypi.org/project/pandoc-acro/";
-    description = "Pandoc filter which manages acronyms in Pandoc flavored Markdown sources";
-    license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ tfc ];
-    mainProgram = "pandoc-acro";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0e33b38e0e8e..97441015d8da 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2776,8 +2776,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  pandoc-acro = callPackage ../tools/misc/pandoc-acro { };
-
   pandoc-imagine = callPackage ../tools/misc/pandoc-imagine { };
 
   pandoc-include = callPackage ../tools/misc/pandoc-include { };
