From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] pandoc-plantuml-filter: migrate to by-name
Date: Tue, 09 Jun 2026 00:00:57 +0000
Message-ID: <529707.patch.c6e864cc6fee@nixpkgs.nixlore.dev>
In-Reply-To: <529707@nixpkgs.nixlore.dev>
References: <529707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529707/commits/c6e864cc6fee03429a0b313b48e8533bf77376bf
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pa/pandoc-plantuml-filter/package.nix     | 34 +++++++++++++++++++
 .../misc/pandoc-plantuml-filter/default.nix   | 34 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-plantuml-filter/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-plantuml-filter/default.nix

diff --git a/pkgs/by-name/pa/pandoc-plantuml-filter/package.nix b/pkgs/by-name/pa/pandoc-plantuml-filter/package.nix
new file mode 100644
index 000000000000..67b55b2564a7
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-plantuml-filter/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pandoc-plantuml-filter";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-9qXeIZuCu44m9EoPCPL7MgEboEwN91OylLfbkwhkZYQ=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [ pandocfilters ];
+
+  meta = {
+    homepage = "https://github.com/timofurrer/pandoc-plantuml-filter";
+    description = "Pandoc filter which converts PlantUML code blocks to PlantUML images";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      cmcdragonkai
+      l33tname
+    ];
+    mainProgram = "pandoc-plantuml";
+  };
+})
diff --git a/pkgs/tools/misc/pandoc-plantuml-filter/default.nix b/pkgs/tools/misc/pandoc-plantuml-filter/default.nix
deleted file mode 100644
index f84e72e72f8b..000000000000
--- a/pkgs/tools/misc/pandoc-plantuml-filter/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchPypi,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "pandoc-plantuml-filter";
-  version = "0.1.5";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9qXeIZuCu44m9EoPCPL7MgEboEwN91OylLfbkwhkZYQ=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = with python3Packages; [ pandocfilters ];
-
-  meta = {
-    homepage = "https://github.com/timofurrer/pandoc-plantuml-filter";
-    description = "Pandoc filter which converts PlantUML code blocks to PlantUML images";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      cmcdragonkai
-      l33tname
-    ];
-    mainProgram = "pandoc-plantuml";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59158c3bedf4..cb5579906d07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2776,8 +2776,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  pandoc-plantuml-filter = callPackage ../tools/misc/pandoc-plantuml-filter { };
-
   pandoc-eqnos = callPackage ../tools/misc/pandoc-eqnos { };
   pandoc-fignos = callPackage ../tools/misc/pandoc-fignos { };
   pandoc-secnos = callPackage ../tools/misc/pandoc-secnos { };
