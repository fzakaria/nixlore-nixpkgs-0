From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] pdfmixtool: move to pkgs/by-name
Date: Sun, 26 Oct 2025 06:10:53 +0000
Message-ID: <455724.patch.7131f8ceac55@nixpkgs.nixlore.dev>
In-Reply-To: <455724@nixpkgs.nixlore.dev>
References: <455724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455724/commits/7131f8ceac5513e5470ec4f669d217ebd39bfce6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/pdfmixtool/default.nix             | 46 -------------------
 pkgs/by-name/pd/pdfmixtool/package.nix        | 46 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 delete mode 100644 pkgs/applications/office/pdfmixtool/default.nix
 create mode 100644 pkgs/by-name/pd/pdfmixtool/package.nix

diff --git a/pkgs/applications/office/pdfmixtool/default.nix b/pkgs/applications/office/pdfmixtool/default.nix
deleted file mode 100644
index 59c43ddb578f..000000000000
--- a/pkgs/applications/office/pdfmixtool/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  cmake,
-  pkg-config,
-  qt6Packages,
-  qpdf,
-  podofo,
-  imagemagick,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pdfmixtool";
-  version = "1.2.1";
-
-  src = fetchFromGitLab {
-    owner = "scarpetta";
-    repo = "pdfmixtool";
-    rev = "v${version}";
-    hash = "sha256-UuRTMLlUIyo2RF+XjI229kkE67ybmllIy98p97PjWCE=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qt6Packages.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    imagemagick
-    qt6Packages.poppler
-    qt6Packages.qtbase
-    qt6Packages.qttools
-    qpdf
-    podofo
-  ];
-
-  meta = with lib; {
-    description = "Application to split, merge, rotate and mix PDF files";
-    mainProgram = "pdfmixtool";
-    homepage = "https://gitlab.com/scarpetta/pdfmixtool";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ onny ];
-  };
-}
diff --git a/pkgs/by-name/pd/pdfmixtool/package.nix b/pkgs/by-name/pd/pdfmixtool/package.nix
new file mode 100644
index 000000000000..59c43ddb578f
--- /dev/null
+++ b/pkgs/by-name/pd/pdfmixtool/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  cmake,
+  pkg-config,
+  qt6Packages,
+  qpdf,
+  podofo,
+  imagemagick,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pdfmixtool";
+  version = "1.2.1";
+
+  src = fetchFromGitLab {
+    owner = "scarpetta";
+    repo = "pdfmixtool";
+    rev = "v${version}";
+    hash = "sha256-UuRTMLlUIyo2RF+XjI229kkE67ybmllIy98p97PjWCE=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt6Packages.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    imagemagick
+    qt6Packages.poppler
+    qt6Packages.qtbase
+    qt6Packages.qttools
+    qpdf
+    podofo
+  ];
+
+  meta = with lib; {
+    description = "Application to split, merge, rotate and mix PDF files";
+    mainProgram = "pdfmixtool";
+    homepage = "https://gitlab.com/scarpetta/pdfmixtool";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8be8163c8b92..2059b990523f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11865,8 +11865,6 @@ with pkgs;
 
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
-  pdfmixtool = callPackage ../applications/office/pdfmixtool { };
-
   pijuice = with python3Packages; toPythonApplication pijuice;
 
   pinegrow6 = callPackage ../applications/editors/pinegrow { pinegrowVersion = "6"; };
