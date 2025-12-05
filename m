From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] avogadro2: migrate to by-name
Date: Fri, 05 Dec 2025 03:11:07 +0000
Message-ID: <467984.patch.9309cdf32700@nixpkgs.nixlore.dev>
In-Reply-To: <467984@nixpkgs.nixlore.dev>
References: <467984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467984/commits/9309cdf32700c43207537012f604541f7f3bc0b4
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/avogadro2/default.nix   | 64 -------------------
 pkgs/by-name/av/avogadro2/package.nix         | 64 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/science/chemistry/avogadro2/default.nix
 create mode 100644 pkgs/by-name/av/avogadro2/package.nix

diff --git a/pkgs/applications/science/chemistry/avogadro2/default.nix b/pkgs/applications/science/chemistry/avogadro2/default.nix
deleted file mode 100644
index 4ec271a6fe3a..000000000000
--- a/pkgs/applications/science/chemistry/avogadro2/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  eigen,
-  avogadrolibs,
-  hdf5,
-  jkqtplotter,
-  openbabel,
-  qt6,
-  mesa,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "avogadro2";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "OpenChemistry";
-    repo = "avogadroapp";
-    rev = finalAttrs.version;
-    hash = "sha256-+/NZwLRrbrfrQqxLqgiqZk6324BGoN+qRfOq7G+UIBE=";
-  };
-
-  postUnpack =
-    let
-      avogadroI18N = fetchFromGitHub {
-        owner = "OpenChemistry";
-        repo = "avogadro-i18n";
-        tag = finalAttrs.version;
-        hash = "sha256-5eiOFJ5tbS+HFbnLbc6sjk62BvXDMQYpPsB4xFpVWXM=";
-      };
-    in
-    ''
-      cp -r ${avogadroI18N} avogadro-i18n
-    '';
-
-  nativeBuildInputs = [
-    cmake
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    avogadrolibs
-    eigen
-    hdf5
-    jkqtplotter
-    qt6.qttools
-  ];
-
-  propagatedBuildInputs = [ openbabel ];
-
-  qtWrapperArgs = [ "--prefix PATH : ${lib.getBin openbabel}/bin" ];
-
-  meta = {
-    description = "Molecule editor and visualizer";
-    mainProgram = "avogadro2";
-    maintainers = with lib.maintainers; [ sheepforce ];
-    homepage = "https://github.com/OpenChemistry/avogadroapp";
-    inherit (mesa.meta) platforms;
-    license = lib.licenses.bsd3;
-  };
-})
diff --git a/pkgs/by-name/av/avogadro2/package.nix b/pkgs/by-name/av/avogadro2/package.nix
new file mode 100644
index 000000000000..4ec271a6fe3a
--- /dev/null
+++ b/pkgs/by-name/av/avogadro2/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  eigen,
+  avogadrolibs,
+  hdf5,
+  jkqtplotter,
+  openbabel,
+  qt6,
+  mesa,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "avogadro2";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenChemistry";
+    repo = "avogadroapp";
+    rev = finalAttrs.version;
+    hash = "sha256-+/NZwLRrbrfrQqxLqgiqZk6324BGoN+qRfOq7G+UIBE=";
+  };
+
+  postUnpack =
+    let
+      avogadroI18N = fetchFromGitHub {
+        owner = "OpenChemistry";
+        repo = "avogadro-i18n";
+        tag = finalAttrs.version;
+        hash = "sha256-5eiOFJ5tbS+HFbnLbc6sjk62BvXDMQYpPsB4xFpVWXM=";
+      };
+    in
+    ''
+      cp -r ${avogadroI18N} avogadro-i18n
+    '';
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    avogadrolibs
+    eigen
+    hdf5
+    jkqtplotter
+    qt6.qttools
+  ];
+
+  propagatedBuildInputs = [ openbabel ];
+
+  qtWrapperArgs = [ "--prefix PATH : ${lib.getBin openbabel}/bin" ];
+
+  meta = {
+    description = "Molecule editor and visualizer";
+    mainProgram = "avogadro2";
+    maintainers = with lib.maintainers; [ sheepforce ];
+    homepage = "https://github.com/OpenChemistry/avogadroapp";
+    inherit (mesa.meta) platforms;
+    license = lib.licenses.bsd3;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 433e88ed0b99..1fde13e51249 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11404,8 +11404,6 @@ with pkgs;
 
   ### SCIENCE/CHEMISTY
 
-  avogadro2 = callPackage ../applications/science/chemistry/avogadro2 { };
-
   libxc_7 = pkgs.libxc.override { version = "7.0.0"; };
 
   molbar = with python3Packages; toPythonApplication molbar;
