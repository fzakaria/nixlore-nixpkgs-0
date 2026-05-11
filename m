From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/43] pandoc-plantuml-filter: migrate to by-name
Date: Mon, 11 May 2026 22:15:38 +0000
Message-ID: <519173.patch.b9b6cd500965@nixpkgs.nixlore.dev>
In-Reply-To: <519173@nixpkgs.nixlore.dev>
References: <519173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519173/commits/b9b6cd50096572e10bea48aa0c0182f7db1d5e46
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pa/pandoc-plantuml-filter/package.nix     | 34 +++++++++++++++++
 .../misc/pandoc-plantuml-filter/default.nix   | 37 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 34 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/pa/pandoc-plantuml-filter/package.nix
 delete mode 100644 pkgs/tools/misc/pandoc-plantuml-filter/default.nix

diff --git a/pkgs/by-name/pa/pandoc-plantuml-filter/package.nix b/pkgs/by-name/pa/pandoc-plantuml-filter/package.nix
new file mode 100644
index 000000000000..ace674916b03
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
+  build-system = [
+    python3Packages.setuptools
+    python3Packages.setuptools-scm
+  ];
+
+  dependencies = [ python3Packages.pandocfilters ];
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
index 194c804fd990..000000000000
--- a/pkgs/tools/misc/pandoc-plantuml-filter/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  setuptools,
-  setuptools-scm,
-  pandocfilters,
-}:
-
-buildPythonApplication rec {
-  pname = "pandoc-plantuml-filter";
-  version = "0.1.5";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-9qXeIZuCu44m9EoPCPL7MgEboEwN91OylLfbkwhkZYQ=";
-  };
-
-  build-system = [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = [ pandocfilters ];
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
index 6c33b63e116d..894beb786edf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2899,8 +2899,6 @@ with pkgs;
 
   optimism = callPackage ../applications/blockchains/optimism { };
 
-  pandoc-plantuml-filter = python3Packages.callPackage ../tools/misc/pandoc-plantuml-filter { };
-
   # pandoc-*nos is a filter suite, where pandoc-xnos has all functionality and the others are used for only specific functionality
   pandoc-eqnos = python3Packages.callPackage ../tools/misc/pandoc-eqnos { };
   pandoc-fignos = python3Packages.callPackage ../tools/misc/pandoc-fignos { };
