From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] avogadrolibs: migrate to by-name
Date: Fri, 05 Dec 2025 03:11:05 +0000
Message-ID: <467984.patch.defff9f32746@nixpkgs.nixlore.dev>
In-Reply-To: <467984@nixpkgs.nixlore.dev>
References: <467984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467984/commits/defff9f32746ad847b0a170c13637d13a1fc600a
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/av/avogadrolibs/package.nix      | 101 ++++++++++++++++++
 .../chemistry/avogadrolibs/default.nix        | 101 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 101 insertions(+), 103 deletions(-)
 create mode 100644 pkgs/by-name/av/avogadrolibs/package.nix
 delete mode 100644 pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix

diff --git a/pkgs/by-name/av/avogadrolibs/package.nix b/pkgs/by-name/av/avogadrolibs/package.nix
new file mode 100644
index 000000000000..476fa6e19eff
--- /dev/null
+++ b/pkgs/by-name/av/avogadrolibs/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zlib,
+  eigen,
+  libGL,
+  spglib,
+  mmtf-cpp,
+  glew,
+  python3,
+  libarchive,
+  libmsym,
+  jkqtplotter,
+  qt6,
+}:
+
+let
+  pythonWP = python3.withPackages (
+    p: with p; [
+      openbabel
+      numpy
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "avogadrolibs";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenChemistry";
+    repo = "avogadrolibs";
+    tag = finalAttrs.version;
+    hash = "sha256-Un1TSXFucCFmHq8DoWQS7RaNgtXiD2JcXGueavugU64=";
+  };
+
+  postUnpack =
+    let
+      # Pure data repositories
+      moleculesRepo = fetchFromGitHub {
+        owner = "OpenChemistry";
+        repo = "molecules";
+        tag = finalAttrs.version;
+        hash = "sha256-hMLf0gYYnQpjSGKcPy4tihNbmpRR7UxnXF/hyhforgI=";
+      };
+      crystalsRepo = fetchFromGitHub {
+        owner = "OpenChemistry";
+        repo = "crystals";
+        tag = finalAttrs.version;
+        hash = "sha256-WhzFldaOt/wJy1kk+ypOkw1OYFT3hqD7j5qGdq9g+IY=";
+      };
+      fragmentsRepo = fetchFromGitHub {
+        owner = "OpenChemistry";
+        repo = "fragments";
+        tag = finalAttrs.version;
+        hash = "sha256-OLLcQX3a9j9rEJtBziEU4fCZB2DiDDzql2mr2KfSp70=";
+      };
+    in
+    ''
+      cp -r ${moleculesRepo} molecules
+      cp -r ${crystalsRepo} crystals
+      cp -r ${fragmentsRepo} fragments
+    '';
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+    pythonWP
+  ];
+
+  buildInputs = [
+    eigen
+    zlib
+    libGL
+    spglib
+    mmtf-cpp
+    glew
+    libarchive
+    libmsym
+    jkqtplotter
+    qt6.qttools
+  ];
+
+  # Fix the broken CMake files to use the correct paths
+  postInstall = ''
+    substituteInPlace $out/lib/cmake/avogadrolibs/AvogadroLibsConfig.cmake \
+      --replace "$out/" ""
+
+    substituteInPlace $out/lib/cmake/avogadrolibs/AvogadroLibsTargets.cmake \
+      --replace "_IMPORT_PREFIX}/$out" "_IMPORT_PREFIX}/"
+  '';
+
+  meta = {
+    description = "Molecule editor and visualizer";
+    maintainers = with lib.maintainers; [ sheepforce ];
+    homepage = "https://github.com/OpenChemistry/avogadrolibs";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl2Only;
+  };
+})
diff --git a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix b/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
deleted file mode 100644
index 476fa6e19eff..000000000000
--- a/pkgs/development/libraries/science/chemistry/avogadrolibs/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  zlib,
-  eigen,
-  libGL,
-  spglib,
-  mmtf-cpp,
-  glew,
-  python3,
-  libarchive,
-  libmsym,
-  jkqtplotter,
-  qt6,
-}:
-
-let
-  pythonWP = python3.withPackages (
-    p: with p; [
-      openbabel
-      numpy
-    ]
-  );
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "avogadrolibs";
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner = "OpenChemistry";
-    repo = "avogadrolibs";
-    tag = finalAttrs.version;
-    hash = "sha256-Un1TSXFucCFmHq8DoWQS7RaNgtXiD2JcXGueavugU64=";
-  };
-
-  postUnpack =
-    let
-      # Pure data repositories
-      moleculesRepo = fetchFromGitHub {
-        owner = "OpenChemistry";
-        repo = "molecules";
-        tag = finalAttrs.version;
-        hash = "sha256-hMLf0gYYnQpjSGKcPy4tihNbmpRR7UxnXF/hyhforgI=";
-      };
-      crystalsRepo = fetchFromGitHub {
-        owner = "OpenChemistry";
-        repo = "crystals";
-        tag = finalAttrs.version;
-        hash = "sha256-WhzFldaOt/wJy1kk+ypOkw1OYFT3hqD7j5qGdq9g+IY=";
-      };
-      fragmentsRepo = fetchFromGitHub {
-        owner = "OpenChemistry";
-        repo = "fragments";
-        tag = finalAttrs.version;
-        hash = "sha256-OLLcQX3a9j9rEJtBziEU4fCZB2DiDDzql2mr2KfSp70=";
-      };
-    in
-    ''
-      cp -r ${moleculesRepo} molecules
-      cp -r ${crystalsRepo} crystals
-      cp -r ${fragmentsRepo} fragments
-    '';
-
-  nativeBuildInputs = [
-    cmake
-    qt6.wrapQtAppsHook
-    pythonWP
-  ];
-
-  buildInputs = [
-    eigen
-    zlib
-    libGL
-    spglib
-    mmtf-cpp
-    glew
-    libarchive
-    libmsym
-    jkqtplotter
-    qt6.qttools
-  ];
-
-  # Fix the broken CMake files to use the correct paths
-  postInstall = ''
-    substituteInPlace $out/lib/cmake/avogadrolibs/AvogadroLibsConfig.cmake \
-      --replace "$out/" ""
-
-    substituteInPlace $out/lib/cmake/avogadrolibs/AvogadroLibsTargets.cmake \
-      --replace "_IMPORT_PREFIX}/$out" "_IMPORT_PREFIX}/"
-  '';
-
-  meta = {
-    description = "Molecule editor and visualizer";
-    maintainers = with lib.maintainers; [ sheepforce ];
-    homepage = "https://github.com/OpenChemistry/avogadrolibs";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl2Only;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aacd720403d5..128c06d12fd9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11404,8 +11404,6 @@ with pkgs;
 
   ### SCIENCE/CHEMISTY
 
-  avogadrolibs = callPackage ../development/libraries/science/chemistry/avogadrolibs { };
-
   molequeue = libsForQt5.callPackage ../development/libraries/science/chemistry/molequeue { };
 
   avogadro2 = callPackage ../applications/science/chemistry/avogadro2 { };
