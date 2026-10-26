From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] simpleitk: move to pkgs/by-name/
Date: Mon, 26 Oct 2026 00:22:23 +0000
Message-ID: <579030.patch.2ef0643b7ce7@nixpkgs.nixlore.dev>
In-Reply-To: <579030@nixpkgs.nixlore.dev>
References: <579030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579030/commits/2ef0643b7ce7cbe81576fea66a5141f21abb3f2e
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simpleitk/package.nix         | 48 +++++++++++++++++++
 .../libraries/simpleitk/default.nix           | 48 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/si/simpleitk/package.nix
 delete mode 100644 pkgs/development/libraries/simpleitk/default.nix

diff --git a/pkgs/by-name/si/simpleitk/package.nix b/pkgs/by-name/si/simpleitk/package.nix
new file mode 100644
index 000000000000..dd75e63fd2fd
--- /dev/null
+++ b/pkgs/by-name/si/simpleitk/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  swig,
+  lua5_4,
+  elastix,
+  itk,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "simpleitk";
+  version = "2.5.6";
+
+  src = fetchFromGitHub {
+    owner = "SimpleITK";
+    repo = "SimpleITK";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yqlD1ymxCuGYWP79TidZL5+qLrNZ3ng2b8Cr2l8dV/g=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    swig
+  ];
+  buildInputs = [
+    elastix
+    lua5_4
+    itk
+  ];
+
+  # 2.0.0: linker error building examples
+  cmakeFlags = [
+    "-DBUILD_EXAMPLES=OFF"
+    "-DBUILD_SHARED_LIBS=OFF"
+    "-DSimpleITK_USE_ELASTIX=ON"
+  ];
+
+  meta = {
+    homepage = "https://www.simpleitk.org";
+    description = "Simplified interface to ITK";
+    changelog = "https://github.com/SimpleITK/SimpleITK/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.asl20;
+  };
+})
diff --git a/pkgs/development/libraries/simpleitk/default.nix b/pkgs/development/libraries/simpleitk/default.nix
deleted file mode 100644
index db343fb5ed7b..000000000000
--- a/pkgs/development/libraries/simpleitk/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  swig,
-  lua,
-  elastix,
-  itk,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "simpleitk";
-  version = "2.5.6";
-
-  src = fetchFromGitHub {
-    owner = "SimpleITK";
-    repo = "SimpleITK";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-yqlD1ymxCuGYWP79TidZL5+qLrNZ3ng2b8Cr2l8dV/g=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    swig
-  ];
-  buildInputs = [
-    elastix
-    lua
-    itk
-  ];
-
-  # 2.0.0: linker error building examples
-  cmakeFlags = [
-    "-DBUILD_EXAMPLES=OFF"
-    "-DBUILD_SHARED_LIBS=OFF"
-    "-DSimpleITK_USE_ELASTIX=ON"
-  ];
-
-  meta = {
-    homepage = "https://www.simpleitk.org";
-    description = "Simplified interface to ITK";
-    changelog = "https://github.com/SimpleITK/SimpleITK/releases/tag/v${finalAttrs.version}";
-    maintainers = with lib.maintainers; [ bcdarwin ];
-    platforms = lib.platforms.linux;
-    license = lib.licenses.asl20;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 722363939733..a268b74c0507 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6360,8 +6360,6 @@ with pkgs;
     avrlibc = pkgsCross.avr.libc;
   };
 
-  simpleitk = callPackage ../development/libraries/simpleitk { lua = lua5_4; };
-
   skawarePackages = recurseIntoAttrs (callPackage ../development/skaware-packages { });
 
   inherit (skawarePackages)
