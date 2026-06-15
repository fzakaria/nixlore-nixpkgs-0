From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/38] pandoc-plantuml-filter: migrate to by-name
Date: Mon, 15 Jun 2026 15:02:13 +0000
Message-ID: <531983.patch.3c6927e59188@nixpkgs.nixlore.dev>
In-Reply-To: <531983@nixpkgs.nixlore.dev>
References: <531983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531983/commits/3c6927e59188e49a96a75d2f62d323dbfc263afc
X-GitHub-Login: TomaSajt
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
index 000000000000..f84e72e72f8b
--- /dev/null
+++ b/pkgs/by-name/pa/pandoc-plantuml-filter/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "pandoc-plantuml-filter";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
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
+}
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
index 7c1e3a0ef63c..88ccadc170c9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2743,8 +2743,6 @@ with pkgs;
 
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
-  pandoc-plantuml-filter = callPackage ../tools/misc/pandoc-plantuml-filter { };
-
   pandoc-eqnos = callPackage ../tools/misc/pandoc-eqnos { };
   pandoc-fignos = callPackage ../tools/misc/pandoc-fignos { };
   pandoc-secnos = callPackage ../tools/misc/pandoc-secnos { };
