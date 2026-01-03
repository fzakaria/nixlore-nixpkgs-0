From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] qgit: move to by-name
Date: Sat, 03 Jan 2026 01:41:44 +0000
Message-ID: <476463.patch.28da6b6ae754@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463/commits/28da6b6ae7540e073908fd97ddd5bb9c2f47ed1a
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/qgit/default.nix       | 43 -------------------
 pkgs/by-name/qg/qgit/package.nix              | 41 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 41 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/applications/version-management/qgit/default.nix
 create mode 100644 pkgs/by-name/qg/qgit/package.nix

diff --git a/pkgs/applications/version-management/qgit/default.nix b/pkgs/applications/version-management/qgit/default.nix
deleted file mode 100644
index cb654c45de32..000000000000
--- a/pkgs/applications/version-management/qgit/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  qtbase,
-  qt5compat,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "qgit";
-  version = "2.13";
-
-  src = fetchFromGitHub {
-    owner = "tibirna";
-    repo = "qgit";
-    rev = "qgit-${finalAttrs.version}";
-    hash = "sha256-hOx6FYccutycp+F3iesj48STFeBM/2r5cw2f5FkBIjY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtbase
-    qt5compat
-  ];
-
-  meta = {
-    license = lib.licenses.gpl2Only;
-    homepage = "https://github.com/tibirna/qgit";
-    description = "Graphical front-end to Git";
-    maintainers = with lib.maintainers; [
-      peterhoeg
-      markuskowa
-    ];
-    inherit (qtbase.meta) platforms;
-    mainProgram = "qgit";
-  };
-})
diff --git a/pkgs/by-name/qg/qgit/package.nix b/pkgs/by-name/qg/qgit/package.nix
new file mode 100644
index 000000000000..e01cf9c46780
--- /dev/null
+++ b/pkgs/by-name/qg/qgit/package.nix
@@ -0,0 +1,41 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qgit";
+  version = "2.13";
+
+  src = fetchFromGitHub {
+    owner = "tibirna";
+    repo = "qgit";
+    rev = "qgit-${finalAttrs.version}";
+    hash = "sha256-hOx6FYccutycp+F3iesj48STFeBM/2r5cw2f5FkBIjY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qt5compat
+  ];
+
+  meta = {
+    license = lib.licenses.gpl2Only;
+    homepage = "https://github.com/tibirna/qgit";
+    description = "Graphical front-end to Git";
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      markuskowa
+    ];
+    inherit (qt6.qtbase.meta) platforms;
+    mainProgram = "qgit";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fa357ead5f9b..ab1283ab50c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1180,8 +1180,6 @@ with pkgs;
       ;
   };
 
-  qgit = qt6Packages.callPackage ../applications/version-management/qgit { };
-
   svn-all-fast-export =
     libsForQt5.callPackage ../applications/version-management/svn-all-fast-export
       { };
