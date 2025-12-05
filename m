From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] molequeue: migrate to by-name
Date: Fri, 05 Dec 2025 03:11:06 +0000
Message-ID: <467984.patch.207a37af3d53@nixpkgs.nixlore.dev>
In-Reply-To: <467984@nixpkgs.nixlore.dev>
References: <467984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467984/commits/207a37af3d5302582d99d7b668c2257773664a40
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/molequeue/package.nix         | 49 +++++++++++++++++++
 .../science/chemistry/molequeue/default.nix   | 47 ------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 49 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/mo/molequeue/package.nix
 delete mode 100644 pkgs/development/libraries/science/chemistry/molequeue/default.nix

diff --git a/pkgs/by-name/mo/molequeue/package.nix b/pkgs/by-name/mo/molequeue/package.nix
new file mode 100644
index 000000000000..a6475b67ae16
--- /dev/null
+++ b/pkgs/by-name/mo/molequeue/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt5,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "molequeue";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenChemistry";
+    repo = "molequeue";
+    tag = finalAttrs.version;
+    hash = "sha256-+NoY8YVseFyBbxc3ttFWiQuHQyy1GN8zvV1jGFjmvLg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [ qt5.qttools ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.3 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  # Fix the broken CMake files to use the correct paths
+  postInstall = ''
+    substituteInPlace $out/lib/cmake/molequeue/MoleQueueConfig.cmake \
+      --replace-fail "$out/" ""
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Desktop integration of high performance computing resources";
+    mainProgram = "molequeue";
+    maintainers = with lib.maintainers; [ sheepforce ];
+    homepage = "https://github.com/OpenChemistry/molequeue";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd3;
+  };
+})
diff --git a/pkgs/development/libraries/science/chemistry/molequeue/default.nix b/pkgs/development/libraries/science/chemistry/molequeue/default.nix
deleted file mode 100644
index 33aa58bd73df..000000000000
--- a/pkgs/development/libraries/science/chemistry/molequeue/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  qttools,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "molequeue";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "OpenChemistry";
-    repo = "molequeue";
-    rev = version;
-    hash = "sha256-+NoY8YVseFyBbxc3ttFWiQuHQyy1GN8zvV1jGFjmvLg=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [ qttools ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.3 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  # Fix the broken CMake files to use the correct paths
-  postInstall = ''
-    substituteInPlace $out/lib/cmake/molequeue/MoleQueueConfig.cmake \
-      --replace "$out/" ""
-  '';
-
-  meta = {
-    description = "Desktop integration of high performance computing resources";
-    mainProgram = "molequeue";
-    maintainers = with lib.maintainers; [ sheepforce ];
-    homepage = "https://github.com/OpenChemistry/molequeue";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.bsd3;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 128c06d12fd9..433e88ed0b99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11404,8 +11404,6 @@ with pkgs;
 
   ### SCIENCE/CHEMISTY
 
-  molequeue = libsForQt5.callPackage ../development/libraries/science/chemistry/molequeue { };
-
   avogadro2 = callPackage ../applications/science/chemistry/avogadro2 { };
 
   libxc_7 = pkgs.libxc.override { version = "7.0.0"; };
