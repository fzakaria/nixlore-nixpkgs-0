From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] qtrvsim: migrate to pkgs/by-name
Date: Wed, 29 Oct 2025 03:11:58 +0000
Message-ID: <456661.patch.6ccdbd9acc0d@nixpkgs.nixlore.dev>
In-Reply-To: <456661@nixpkgs.nixlore.dev>
References: <456661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456661/commits/6ccdbd9acc0dd312b552e997c0579d37bc7655b7
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../computer-architecture/qtrvsim/default.nix | 40 -------------------
 pkgs/by-name/qt/qtrvsim/package.nix           | 39 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 39 insertions(+), 42 deletions(-)
 delete mode 100644 pkgs/applications/science/computer-architecture/qtrvsim/default.nix
 create mode 100644 pkgs/by-name/qt/qtrvsim/package.nix

diff --git a/pkgs/applications/science/computer-architecture/qtrvsim/default.nix b/pkgs/applications/science/computer-architecture/qtrvsim/default.nix
deleted file mode 100644
index 19e76f532765..000000000000
--- a/pkgs/applications/science/computer-architecture/qtrvsim/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  wrapQtAppsHook,
-  qtbase,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "QtRVSim";
-  version = "0.9.8";
-
-  src = fetchFromGitHub {
-    owner = "cvut";
-    repo = "qtrvsim";
-    tag = "v${version}";
-    sha256 = "sha256-+EpPDA2+mBTdQjq6i9TN11yeXqvJA28JtmdNihM1a/U=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [ qtbase ];
-
-  meta = with lib; {
-    description = "RISC-V CPU simulator for education purposes";
-    longDescription = ''
-      RISC-V CPU simulator for education purposes with pipeline and cache visualization.
-      Developed at FEE CTU for computer architecture classes.
-    '';
-    homepage = "https://github.com/cvut/qtrvsim";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ jdupak ];
-    mainProgram = "qtrvsim_gui";
-  };
-}
diff --git a/pkgs/by-name/qt/qtrvsim/package.nix b/pkgs/by-name/qt/qtrvsim/package.nix
new file mode 100644
index 000000000000..52f3379e2057
--- /dev/null
+++ b/pkgs/by-name/qt/qtrvsim/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "QtRVSim";
+  version = "0.9.8";
+
+  src = fetchFromGitHub {
+    owner = "cvut";
+    repo = "qtrvsim";
+    tag = "v${version}";
+    sha256 = "sha256-+EpPDA2+mBTdQjq6i9TN11yeXqvJA28JtmdNihM1a/U=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [ libsForQt5.qtbase ];
+
+  meta = with lib; {
+    description = "RISC-V CPU simulator for education purposes";
+    longDescription = ''
+      RISC-V CPU simulator for education purposes with pipeline and cache visualization.
+      Developed at FEE CTU for computer architecture classes.
+    '';
+    homepage = "https://github.com/cvut/qtrvsim";
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux ++ platforms.darwin;
+    maintainers = with maintainers; [ jdupak ];
+    mainProgram = "qtrvsim_gui";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 636f1331465a..e8213ae1a10f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14374,8 +14374,6 @@ with pkgs;
 
   qmake2cmake = python3Packages.callPackage ../tools/misc/qmake2cmake { };
 
-  qtrvsim = libsForQt5.callPackage ../applications/science/computer-architecture/qtrvsim { };
-
   sail-riscv = callPackage ../applications/virtualization/sail-riscv {
     inherit (ocamlPackages) sail;
   };
