From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] c-blosc2: 2.23.1 -> 3.0.2
Date: Mon, 04 May 2026 21:02:58 +0000
Message-ID: <516637.patch.610d42cb8f3f@nixpkgs.nixlore.dev>
In-Reply-To: <516637@nixpkgs.nixlore.dev>
References: <516637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516637/commits/610d42cb8f3fb8ff392e08615d568955260ebfbe
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now requiring a separate fetch of zfp, and the added awkwardness
that brings
---
 pkgs/by-name/c-/c-blosc2/package.nix          | 74 ++++++++++++++-----
 .../c-/c-blosc2/restore-blosc2-max-dim.patch  | 22 ++++++
 2 files changed, 76 insertions(+), 20 deletions(-)
 create mode 100644 pkgs/by-name/c-/c-blosc2/restore-blosc2-max-dim.patch

diff --git a/pkgs/by-name/c-/c-blosc2/package.nix b/pkgs/by-name/c-/c-blosc2/package.nix
index 70671f1509ac..4a46a3c5891c 100644
--- a/pkgs/by-name/c-/c-blosc2/package.nix
+++ b/pkgs/by-name/c-/c-blosc2/package.nix
@@ -12,16 +12,63 @@
   zstd,
 }:
 
+let
+  zfpVersion = "1.0.1";
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "c-blosc2";
-  version = "2.23.1";
+  version = "3.0.2";
 
-  src = fetchFromGitHub {
-    owner = "Blosc";
-    repo = "c-blosc2";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-iyEB1Hnvo42tMHyB4pDfXru5doFwNiFuxq21Tr3zLIg=";
-  };
+  srcs = [
+    (fetchFromGitHub {
+      owner = "Blosc";
+      repo = "c-blosc2";
+      rev = "v${finalAttrs.version}";
+      sha256 = "sha256-YR8iArp81QK12RazxYMVq3YEFaR24TFKCHDkvjwJIhE=";
+    })
+    (fetchFromGitHub {
+      name = "zfp";
+      owner = "LLNL";
+      repo = "zfp";
+      rev = zfpVersion;
+      hash = "sha256-iZxA4lIviZQgaeHj6tEQzEFSKocfgpUyf4WvUykb9qk=";
+    })
+  ];
+  sourceRoot = "source";
+
+  # perform parameter expansion for cmakeFlags
+  preUnpack =
+    let
+      cmakeFlags = toString [
+        (lib.cmakeBool "BUILD_STATIC" static)
+        (lib.cmakeBool "BUILD_SHARED" (!static))
+
+        (lib.cmakeBool "PREFER_EXTERNAL_LZ4" true)
+        (lib.cmakeBool "PREFER_EXTERNAL_ZLIB" true)
+        (lib.cmakeBool "PREFER_EXTERNAL_ZSTD" true)
+
+        (lib.cmakeBool "BUILD_EXAMPLES" false)
+        (lib.cmakeBool "BUILD_BENCHMARKS" false)
+        (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
+
+        (lib.cmakeFeature "BLOSC_ZFP_SOURCE_DIR" "$PWD/zfp")
+      ];
+    in
+    ''
+      export cmakeFlags="${cmakeFlags}"
+    '';
+  postUnpack = ''
+    # ensure our separately pinned versions correspond to those in source
+    if ! grep -F 'BLOSC_ZFP_VERSION "${zfpVersion}"' source/CMakeLists.txt ; then
+      echo 'Expected to find BLOSC_ZFP_VERSION "${zfpVersion}" in source/CMakeLists.txt:' \
+        'has zfp source been updated to match pinned version?'
+      exit 1
+    fi
+  '';
+
+  patches = [
+    ./restore-blosc2-max-dim.patch
+  ];
 
   # https://github.com/NixOS/nixpkgs/issues/144170
   postPatch = ''
@@ -39,19 +86,6 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ];
 
-  cmakeFlags = [
-    "-DBUILD_STATIC=${if static then "ON" else "OFF"}"
-    "-DBUILD_SHARED=${if static then "OFF" else "ON"}"
-
-    "-DPREFER_EXTERNAL_LZ4=ON"
-    "-DPREFER_EXTERNAL_ZLIB=ON"
-    "-DPREFER_EXTERNAL_ZSTD=ON"
-
-    "-DBUILD_EXAMPLES=OFF"
-    "-DBUILD_BENCHMARKS=OFF"
-    "-DBUILD_TESTS=${if finalAttrs.finalPackage.doCheck then "ON" else "OFF"}"
-  ];
-
   doCheck = !static;
   # possibly https://github.com/Blosc/c-blosc2/issues/432
   enableParallelChecking = false;
diff --git a/pkgs/by-name/c-/c-blosc2/restore-blosc2-max-dim.patch b/pkgs/by-name/c-/c-blosc2/restore-blosc2-max-dim.patch
new file mode 100644
index 000000000000..cc9406f9fbec
--- /dev/null
+++ b/pkgs/by-name/c-/c-blosc2/restore-blosc2-max-dim.patch
@@ -0,0 +1,22 @@
+See https://github.com/Blosc/c-blosc2/issues/769
+
+3.0.0 removed BLOSC2_MAX_DIM. Restoring it temporarily allows
+us to upgrade past 3.0.0 without waiting for every depending
+package to upgrade their bundled hdf5-blosc2 past
+https://github.com/Blosc/HDF5-Blosc2/pull/3. Remove once
+hdf5plugin, pytables et al compile without it.
+
+--- b/include/blosc2.h
++++ a/include/blosc2.h
+@@ -39,8 +39,11 @@
+ #ifdef __cplusplus
+ extern "C" {
+ #endif
++
++/* The maximum number of dimensions for Blosc2 NDim arrays */
++#define BLOSC2_MAX_DIM 8
+ 
+ // For compatibility with the Blosc 1.x series
+ #ifdef BLOSC1_COMPAT
+   // Blosc2 symbols that should be accessible from Blosc 1.x API
+   #define BLOSC_VERSION_MAJOR BLOSC2_VERSION_MAJOR
