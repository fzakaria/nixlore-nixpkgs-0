From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/43] pandoc-acro: migrate to by-name
Date: Mon, 11 May 2026 22:15:34 +0000
Message-ID: <519173.patch.e4847d62140e@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/e4847d62140e6a95b4daa244c9792d2233a8a240
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pandoc-acro/package.nix | 69 ++++++++++++++++++++++++
 pkgs/tools/misc/pandoc-acro/default.nix | 71 -------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 69 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-acro/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-acro/default.nix

diff --git a/pkgs/by-name/pa/pandoc-acro/package.nix b/pkgs/by-name/pa/pandoc-acro/package.nix
new file mode 100644
index 000000000000..5984d4afd958
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-acro/package.nix
@@ -0,0 +1,69 @@
+{
+  python3Packages,
+  fetchPypi,
+  lib,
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
+  propagatedBuildInputs = [
+    python3Packages.pandocfilters
+    python3Packages.panflute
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
index 95f15d32d76c..000000000000
--- a/pkgs/tools/misc/pandoc-acro/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{
-  buildPythonApplication,
-  fetchPypi,
-  pandocfilters,
-  panflute,
-  lib,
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
-buildPythonApplication {
-  format = "setuptools";
-  inherit pname version src;
-
-  propagatedBuildInputs = [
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
index 1c4625f64588..7cace8ea3ca2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2899,8 +2899,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-acro = python3Packages.callPackage ../tools/misc/pandoc-acro { };
-
   pandoc-imagine = python3Packages.callPackage ../tools/misc/pandoc-imagine { };
 
   pandoc-include = python3Packages.callPackage ../tools/misc/pandoc-include { };
