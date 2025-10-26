From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pdfmixtool: 1.1.1 -> 1.2.1
Date: Sun, 26 Oct 2025 06:10:52 +0000
Message-ID: <455724.patch.84133ae0b764@nixpkgs.nixlore.dev>
In-Reply-To: <455724@nixpkgs.nixlore.dev>
References: <455724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455724/commits/84133ae0b76419e4d97b9fa6d004ecf28d92deb2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/scarpetta/pdfmixtool/-/compare/v1.1.1...1.2.1
---
 .../office/pdfmixtool/default.nix             | 32 ++++++-------------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 10 insertions(+), 24 deletions(-)

diff --git a/pkgs/applications/office/pdfmixtool/default.nix b/pkgs/applications/office/pdfmixtool/default.nix
index f19bd4dadf93..59c43ddb578f 100644
--- a/pkgs/applications/office/pdfmixtool/default.nix
+++ b/pkgs/applications/office/pdfmixtool/default.nix
@@ -1,55 +1,41 @@
 {
   lib,
-  mkDerivation,
+  stdenv,
   fetchFromGitLab,
-  fetchpatch,
-  fetchpatch2,
   cmake,
   pkg-config,
-  qtbase,
-  qttools,
+  qt6Packages,
   qpdf,
   podofo,
   imagemagick,
 }:
 
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "pdfmixtool";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchFromGitLab {
     owner = "scarpetta";
     repo = "pdfmixtool";
     rev = "v${version}";
-    hash = "sha256-fgtRKUG6J/CM6cXUTHWAPemqL8loWZT3wZmGdRHldq8=";
+    hash = "sha256-UuRTMLlUIyo2RF+XjI229kkE67ybmllIy98p97PjWCE=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
+    qt6Packages.wrapQtAppsHook
   ];
 
   buildInputs = [
     imagemagick
-    qtbase
-    qttools
+    qt6Packages.poppler
+    qt6Packages.qtbase
+    qt6Packages.qttools
     qpdf
     podofo
   ];
 
-  patches = [
-    # fix incompatibility with qpdf11.3.0 usage of c++17 - delete this patch when we reach pdfmixtool version > v1.1.1
-    (fetchpatch {
-      url = "https://gitlab.com/scarpetta/pdfmixtool/-/commit/bd5f78c3a4d977d9b0c74302ce2521c737189b43.diff";
-      hash = "sha256-h2g5toFqgEEnObd2TYQms1a1WFTgN7VsIHyy0Uyq4/I=";
-    })
-    # https://gitlab.com/scarpetta/pdfmixtool/-/merge_requests/14
-    (fetchpatch2 {
-      url = "https://gitlab.com/scarpetta/pdfmixtool/-/commit/268291317ccd1805dc1c801ff88641ba06c6a7f0.patch";
-      hash = "sha256-56bDoFtE+IOQHcV9xPfyrgYYFvTfB0QiLIfRl91irb0=";
-    })
-  ];
-
   meta = with lib; {
     description = "Application to split, merge, rotate and mix PDF files";
     mainProgram = "pdfmixtool";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 911fdc7cdb23..8be8163c8b92 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11865,7 +11865,7 @@ with pkgs;
 
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
-  pdfmixtool = libsForQt5.callPackage ../applications/office/pdfmixtool { };
+  pdfmixtool = callPackage ../applications/office/pdfmixtool { };
 
   pijuice = with python3Packages; toPythonApplication pijuice;
 
