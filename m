From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openusd: test for materialx component syntax
Date: Tue, 26 May 2026 17:55:32 +0000
Message-ID: <524526.patch.8ee3bc597ab4@nixpkgs.nixlore.dev>
In-Reply-To: <524526@nixpkgs.nixlore.dev>
References: <524526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524526/commits/8ee3bc597ab435d303709a000e657eea620fff86
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openusd/default.nix        |  7 +---
 .../openusd/materialx-components.patch        | 34 +++++++++++++++++++
 2 files changed, 35 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/openusd/materialx-components.patch

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 16174e934857..e9409ff3cb4d 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -72,12 +72,7 @@ buildPythonPackage rec {
       url = "https://github.com/PixarAnimationStudios/OpenUSD/commit/9ea3bc1ab550ec46c426dab04292d9667ccd2518.patch?full_index=1";
       hash = "sha256-QjA3kjUDsSleUr+S/bQLb+QK723SNFvnmRPT+ojjgq8=";
     })
-    (fetchpatch {
-      # https://github.com/PixarAnimationStudios/OpenUSD/pull/3648
-      name = "propagate-dependencies-opengl.patch";
-      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/usd/-/raw/41469f20113d3550c5b42e67d1139dedc1062b8c/usd-find-dependency-OpenGL.patch?full_index=1";
-      hash = "sha256-aUWGKn365qov0ttGOq5GgNxYGIGZ4DfmeMJfakbOugQ=";
-    })
+    ./materialx-components.patch
   ];
 
   env.OSL_LOCATION = lib.optionalString withOsl "${openshadinglanguage}";
diff --git a/pkgs/development/python-modules/openusd/materialx-components.patch b/pkgs/development/python-modules/openusd/materialx-components.patch
new file mode 100644
index 000000000000..1583da481157
--- /dev/null
+++ b/pkgs/development/python-modules/openusd/materialx-components.patch
@@ -0,0 +1,34 @@
+diff --git a/cmake/defaults/Packages.cmake b/cmake/defaults/Packages.cmake
+index ad3453ed3..99df751a7 100644
+--- a/cmake/defaults/Packages.cmake
++++ b/cmake/defaults/Packages.cmake
+@@ -294,7 +294,11 @@ if (PXR_BUILD_DRACO_PLUGIN)
+ endif()
+ 
+ if (PXR_ENABLE_MATERIALX_SUPPORT)
+-    find_package(MaterialX REQUIRED)
++    # MaterialX versions before 1.39.5 do not support package components.
++    find_package(MaterialX QUIET COMPONENTS RenderGlsl)
++    if (NOT MaterialX_FOUND)
++        find_package(MaterialX REQUIRED)
++    endif()
+     add_definitions(-DPXR_MATERIALX_SUPPORT_ENABLED)
+ endif()
+ 
+diff --git a/pxr/pxrConfig.cmake.in b/pxr/pxrConfig.cmake.in
+index 1a28e14d6..4403d036c 100644
+--- a/pxr/pxrConfig.cmake.in
++++ b/pxr/pxrConfig.cmake.in
+@@ -87,7 +87,11 @@ if(@PXR_ENABLE_MATERIALX_SUPPORT@)
+             set(MaterialX_DIR [[@MaterialX_DIR@]])
+         endif()
+     endif()
+-    find_dependency(MaterialX)
++    # MaterialX versions before 1.39.5 do not support package components.
++    find_package(MaterialX QUIET COMPONENTS RenderGlsl)
++    if (NOT MaterialX_FOUND)
++        find_dependency(MaterialX)
++    endif()
+ endif()
+ 
+ # Similar to MaterialX above, we are using Imath's cmake package config, so set
