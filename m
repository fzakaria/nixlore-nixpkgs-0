From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] tikzit: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:37 +0000
Message-ID: <483842.patch.7df68118d1cf@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/7df68118d1cfcc711a7aa07fa51264b6a1d60898
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ti/tikzit/package.nix        | 54 +++++++++++++++++++++
 pkgs/tools/typesetting/tikzit/default.nix | 57 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 54 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/ti/tikzit/package.nix
 delete mode 100644 pkgs/tools/typesetting/tikzit/default.nix

diff --git a/pkgs/by-name/ti/tikzit/package.nix b/pkgs/by-name/ti/tikzit/package.nix
new file mode 100644
index 000000000000..4531d766617c
--- /dev/null
+++ b/pkgs/by-name/ti/tikzit/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt5,
+  flex,
+  bison,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "tikzit";
+  version = "2.1.6";
+
+  src = fetchFromGitHub {
+    owner = "tikzit";
+    repo = "tikzit";
+    rev = "v2.1.6";
+    sha256 = "0ba99pgv54pj1xvhrwn9db2w0v4h07vsjajcnhpa2smy88ypg32h";
+  };
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.qttools
+    flex
+    bison
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    qt5.qtbase
+    libsForQt5.poppler
+  ];
+
+  # src/data/tikzlexer.l:29:10: fatal error: tikzparser.parser.hpp: No such file or directory
+  enableParallelBuilding = false;
+
+  meta = {
+    description = "Graphical tool for rapidly creating graphs and diagrams using PGF/TikZ";
+    longDescription = ''
+      TikZiT is a simple GUI editor for graphs and string diagrams.
+      Its native file format is a subset of PGF/TikZ, which means TikZiT files
+      can be included directly in papers typeset using LaTeX.
+      For preview support the texlive package 'preview' has to be installed.
+    '';
+    homepage = "https://tikzit.github.io/";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = [
+      lib.maintainers.iblech
+      lib.maintainers.mgttlinger
+    ];
+    mainProgram = "tikzit";
+  };
+}
diff --git a/pkgs/tools/typesetting/tikzit/default.nix b/pkgs/tools/typesetting/tikzit/default.nix
deleted file mode 100644
index 481bc29d1d6f..000000000000
--- a/pkgs/tools/typesetting/tikzit/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  qmake,
-  qttools,
-  qtbase,
-  poppler,
-  flex,
-  bison,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation {
-  pname = "tikzit";
-  version = "2.1.6";
-
-  src = fetchFromGitHub {
-    owner = "tikzit";
-    repo = "tikzit";
-    rev = "v2.1.6";
-    sha256 = "0ba99pgv54pj1xvhrwn9db2w0v4h07vsjajcnhpa2smy88ypg32h";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    qttools
-    flex
-    bison
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    qtbase
-    poppler
-  ];
-
-  # src/data/tikzlexer.l:29:10: fatal error: tikzparser.parser.hpp: No such file or directory
-  enableParallelBuilding = false;
-
-  meta = {
-    description = "Graphical tool for rapidly creating graphs and diagrams using PGF/TikZ";
-    longDescription = ''
-      TikZiT is a simple GUI editor for graphs and string diagrams.
-      Its native file format is a subset of PGF/TikZ, which means TikZiT files
-      can be included directly in papers typeset using LaTeX.
-      For preview support the texlive package 'preview' has to be installed.
-    '';
-    homepage = "https://tikzit.github.io/";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.all;
-    maintainers = [
-      lib.maintainers.iblech
-      lib.maintainers.mgttlinger
-    ];
-    mainProgram = "tikzit";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 744239ca6bb0..e5bcf8ee3b6c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3583,8 +3583,6 @@ with pkgs;
 
   tinc = callPackage ../tools/networking/tinc { };
 
-  tikzit = libsForQt5.callPackage ../tools/typesetting/tikzit { };
-
   tinc_pre = callPackage ../tools/networking/tinc/pre.nix { };
 
   tldr-hs = haskellPackages.tldr;
