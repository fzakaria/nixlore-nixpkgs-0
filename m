From: "ShaddyDC" <piorr@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.openusd: 25.05.01 -> 26.11.1
Date: Sat, 07 Nov 2026 12:07:54 +0000
Message-ID: <584455.patch.5ec6b6e87059@nixpkgs.nixlore.dev>
In-Reply-To: <584455@nixpkgs.nixlore.dev>
References: <584455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584455/commits/5ec6b6e870598763840a7a57c040e877228fbf9a
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-92211 (GHSA-75r4-2rhh-hrxw) and the other OpenUSD
security advisories fixed since 25.05.01, including GHSA-58p5-r2f6-g2cj,
GHSA-8wwg-27mq-f669 (bundled libaom), GHSA-grjp-54v3-c442,
GHSA-q75h-g2h7-fgxg, GHSA-8878-wr6v-j5cm, GHSA-qgc5-vc49-x7jw and
GHSA-5hf7-7jmm-gqcf.

Same package expression as the master update in #583758 (26.05 ->
26.11.1). Compared to 25.05.01, the embree 4 patch is now upstream and
dropped, the OpenImageIO plugin is enabled (required by sdrOsl since
26.11) and the Python install directory is set via
PXR_PYTHON_INSTALL_DIR.

Upstream's pxrConfig.cmake does not find OpenImageIO and Embree, although
the exported hioOiio/sdrOsl and hdEmbree targets link against their
imported targets, which breaks find_package(pxr) in consumers such as
f3d. Add the missing find_dependency calls and propagate openimageio and
embree.

Changelog: https://github.com/PixarAnimationStudios/OpenUSD/blob/v26.11.1/CHANGELOG.md

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/openusd/default.nix        | 27 +++++++------------
 .../openusd/pxrconfig-find-dependencies.patch | 21 +++++++++++++++
 2 files changed, 31 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/python-modules/openusd/pxrconfig-find-dependencies.patch

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 16174e934857..6eaa528ec70a 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -4,7 +4,6 @@
   boost,
   buildPythonPackage,
   cmake,
-  distutils,
   doxygen,
   draco,
   embree,
@@ -53,31 +52,28 @@ in
 
 buildPythonPackage rec {
   pname = "openusd";
-  version = "25.05.01";
+  version = "26.11.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "PixarAnimationStudios";
     repo = "OpenUSD";
     tag = "v${version}";
-    hash = "sha256-gxikEC4MqTkhgYaRsCVYtS/VmXClSaCMdzpQ0LmiR7Q=";
+    hash = "sha256-mNqtPJMHxMJTl1FG6eihkJGjTZ8FB6zBRVPP7u5FjY4=";
   };
 
   outputs = [ "out" ] ++ lib.optional withDocs "doc";
 
   patches = [
-    (fetchpatch {
-      name = "port-to-embree-4.patch";
-      # https://github.com/PixarAnimationStudios/OpenUSD/pull/2266
-      url = "https://github.com/PixarAnimationStudios/OpenUSD/commit/9ea3bc1ab550ec46c426dab04292d9667ccd2518.patch?full_index=1";
-      hash = "sha256-QjA3kjUDsSleUr+S/bQLb+QK723SNFvnmRPT+ojjgq8=";
-    })
     (fetchpatch {
       # https://github.com/PixarAnimationStudios/OpenUSD/pull/3648
       name = "propagate-dependencies-opengl.patch";
       url = "https://gitlab.archlinux.org/archlinux/packaging/packages/usd/-/raw/41469f20113d3550c5b42e67d1139dedc1062b8c/usd-find-dependency-OpenGL.patch?full_index=1";
       hash = "sha256-aUWGKn365qov0ttGOq5GgNxYGIGZ4DfmeMJfakbOugQ=";
     })
+    # Plugins link the imported targets of OpenImageIO and Embree, but
+    # pxrConfig.cmake doesn't find them, breaking consumers like f3d
+    ./pxrconfig-find-dependencies.patch
   ];
 
   env.OSL_LOCATION = lib.optionalString withOsl "${openshadinglanguage}";
@@ -89,9 +85,11 @@ buildPythonPackage rec {
     "-DPXR_BUILD_EXAMPLES=OFF"
     "-DPXR_BUILD_IMAGING=ON"
     "-DPXR_BUILD_MONOLITHIC=ON" # Seems to be commonly linked to monolithically
+    "-DPXR_BUILD_OPENIMAGEIO_PLUGIN=ON"
     "-DPXR_BUILD_TESTS=OFF"
     "-DPXR_BUILD_TUTORIALS=OFF"
     "-DPXR_BUILD_USD_IMAGING=ON"
+    "-DPXR_PYTHON_INSTALL_DIR=${python.sitePackages}"
     "-DPYSIDE_BIN_DIR=${pyside-tools-uic}/bin"
     (lib.cmakeBool "PXR_BUILD_DOCUMENTATION" withDocs)
     (lib.cmakeBool "PXR_BUILD_PYTHON_DOCUMENTATION" withDocs)
@@ -138,11 +136,12 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     boost
+    embree
     jinja2
     numpy
+    openimageio
     opensubdiv
     pyopengl
-    distutils
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libGL
@@ -158,13 +157,7 @@ buildPythonPackage rec {
     "pxr.Usd"
   ];
 
-  postInstall = ''
-    # Make python lib properly accessible
-    target_dir=$out/${python.sitePackages}
-    mkdir -p $(dirname $target_dir)
-    mv $out/lib/python $target_dir
-  ''
-  + lib.optionalString withDocs ''
+  postInstall = lib.optionalString withDocs ''
     mv $out/docs $doc
   '';
 
diff --git a/pkgs/development/python-modules/openusd/pxrconfig-find-dependencies.patch b/pkgs/development/python-modules/openusd/pxrconfig-find-dependencies.patch
new file mode 100644
index 000000000000..f0b227fbd19a
--- /dev/null
+++ b/pkgs/development/python-modules/openusd/pxrconfig-find-dependencies.patch
@@ -0,0 +1,21 @@
+diff --git a/pxr/pxrConfig.cmake.in b/pxr/pxrConfig.cmake.in
+index 680d3c72c..632d0e942 100644
+--- a/pxr/pxrConfig.cmake.in
++++ b/pxr/pxrConfig.cmake.in
+@@ -78,6 +78,16 @@ if (@PXR_BUILD_IMAGING@) # if (PXR_BUILD_IMAGING)
+     endif()
+ endif()
+ 
++# Plugins link against the imported targets of these dependencies (hioOiio and
++# sdrOsl against OpenImageIO::OpenImageIO, hdEmbree against embree), so
++# consumers need to find them as well.
++if (@PXR_BUILD_OPENIMAGEIO_PLUGIN@ OR @PXR_ENABLE_OSL_SUPPORT@) # if (PXR_BUILD_OPENIMAGEIO_PLUGIN OR PXR_ENABLE_OSL_SUPPORT)
++    find_dependency(OpenImageIO CONFIG)
++endif()
++if (@PXR_BUILD_EMBREE_PLUGIN@) # if (PXR_BUILD_EMBREE_PLUGIN)
++    find_dependency(Embree 4 CONFIG)
++endif()
++
+ # If MaterialX support was enabled for this USD build, try to find the
+ # associated import targets by invoking the same FindMaterialX.cmake
+ # module that was used for that build. This can be overridden by
