From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/38] pandoc-drawio-filter: migrate to by-name
Date: Mon, 15 Jun 2026 15:02:12 +0000
Message-ID: <531983.patch.7437d3628c20@nixpkgs.nixlore.dev>
In-Reply-To: <531983@nixpkgs.nixlore.dev>
References: <531983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531983/commits/7437d3628c20987a96739f0c9c674d01b24c6c67
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pa/pandoc-drawio-filter/package.nix       | 58 +++++++++++++++++++
 .../misc/pandoc-drawio-filter/default.nix     | 58 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 58 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-drawio-filter/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-drawio-filter/default.nix

diff --git a/pkgs/by-name/pa/pandoc-drawio-filter/package.nix b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
new file mode 100644
index 000000000000..dad4b5e784be
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  drawio-headless,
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
index dad4b5e784be..000000000000
--- a/pkgs/tools/misc/pandoc-drawio-filter/default.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  drawio-headless,
-  pandoc,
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
-  pandoc-drawio-filter = python3Packages.buildPythonApplication {
-    format = "setuptools";
-    pname = "pandoc-drawio-filter";
-
-    inherit src version;
-
-    propagatedBuildInputs = [
-      drawio-headless
-      python3Packages.pandocfilters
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
index 57bea220e933..7c1e3a0ef63c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2743,8 +2743,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  pandoc-drawio-filter = callPackage ../tools/misc/pandoc-drawio-filter { };
-
   pandoc-plantuml-filter = callPackage ../tools/misc/pandoc-plantuml-filter { };
 
   pandoc-eqnos = callPackage ../tools/misc/pandoc-eqnos { };
