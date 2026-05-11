From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/43] pandoc-drawio-filter: migrate to by-name
Date: Mon, 11 May 2026 22:15:37 +0000
Message-ID: <519173.patch.da29fc57961d@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/da29fc57961df1fd0d5acc0cebc2321d880ffffb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pa/pandoc-drawio-filter/package.nix       | 58 ++++++++++++++++++
 .../misc/pandoc-drawio-filter/default.nix     | 59 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-drawio-filter/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-drawio-filter/default.nix

diff --git a/pkgs/by-name/pa/pandoc-drawio-filter/package.nix b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
new file mode 100644
index 000000000000..ca0b9ac483f8
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
@@ -0,0 +1,58 @@
+{
+  python3Packages,
+  drawio-headless,
+  fetchFromGitHub,
+  lib,
+  pandoc,
+  runCommand,
+  texliveTeTeX,
+}:
+
+let
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "tfc";
+    repo = "pandoc-drawio-filter";
+    rev = version;
+    sha256 = "sha256-2XJSAfxqEmmamWIAM3vZqi0mZjUUugmR3zWw8Imjadk=";
+  };
+
+  pandoc-drawio-filter = python3Packages.buildPythonApplication {
+    format = "setuptools";
+    pname = "pandoc-drawio-filter";
+
+    inherit src version;
+
+    propagatedBuildInputs = [
+      drawio-headless
+      python3Packages.pandocfilters
+    ];
+
+    passthru.tests.example-doc =
+      let
+        env = {
+          nativeBuildInputs = [
+            pandoc
+            pandoc-drawio-filter
+            texliveTeTeX
+          ];
+        };
+      in
+      runCommand "$pandoc-drawio-filter-example-doc.pdf" env ''
+        cp -r ${src}/example/* .
+        pandoc -F pandoc-drawio example.md -T pdf -o $out
+      '';
+
+    meta = {
+      homepage = "https://github.com/tfc/pandoc-drawio-filter";
+      description = "Pandoc filter which converts draw.io diagrams to PDF";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ tfc ];
+      mainProgram = "pandoc-drawio";
+    };
+  };
+
+in
+
+pandoc-drawio-filter
diff --git a/pkgs/tools/misc/pandoc-drawio-filter/default.nix b/pkgs/tools/misc/pandoc-drawio-filter/default.nix
deleted file mode 100644
index c49a057289b1..000000000000
--- a/pkgs/tools/misc/pandoc-drawio-filter/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  buildPythonApplication,
-  drawio-headless,
-  fetchFromGitHub,
-  lib,
-  pandoc,
-  pandocfilters,
-  runCommand,
-  texliveTeTeX,
-}:
-
-let
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "tfc";
-    repo = "pandoc-drawio-filter";
-    rev = version;
-    sha256 = "sha256-2XJSAfxqEmmamWIAM3vZqi0mZjUUugmR3zWw8Imjadk=";
-  };
-
-  pandoc-drawio-filter = buildPythonApplication {
-    format = "setuptools";
-    pname = "pandoc-drawio-filter";
-
-    inherit src version;
-
-    propagatedBuildInputs = [
-      drawio-headless
-      pandocfilters
-    ];
-
-    passthru.tests.example-doc =
-      let
-        env = {
-          nativeBuildInputs = [
-            pandoc
-            pandoc-drawio-filter
-            texliveTeTeX
-          ];
-        };
-      in
-      runCommand "$pandoc-drawio-filter-example-doc.pdf" env ''
-        cp -r ${src}/example/* .
-        pandoc -F pandoc-drawio example.md -T pdf -o $out
-      '';
-
-    meta = {
-      homepage = "https://github.com/tfc/pandoc-drawio-filter";
-      description = "Pandoc filter which converts draw.io diagrams to PDF";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ tfc ];
-      mainProgram = "pandoc-drawio";
-    };
-  };
-
-in
-
-pandoc-drawio-filter
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7b180bd06952..6c33b63e116d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2899,8 +2899,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-drawio-filter = python3Packages.callPackage ../tools/misc/pandoc-drawio-filter { };
-
   pandoc-plantuml-filter = python3Packages.callPackage ../tools/misc/pandoc-plantuml-filter { };
 
   # pandoc-*nos is a filter suite, where pandoc-xnos has all functionality and the others are used for only specific functionality
