From: "mtpham99" <pham.matthew+git@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanobench: 4.3.11 -> 4.6.0
Date: Sun, 11 Oct 2026 21:01:53 +0000
Message-ID: <572964.patch.a23ee9ffceeb@nixpkgs.nixlore.dev>
In-Reply-To: <572964@nixpkgs.nixlore.dev>
References: <572964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572964/commits/a23ee9ffceebe41845a499ceee566697893b36f2
X-GitHub-Login: mtpham99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/martinus/nanobench/releases/tag/v4.6.0

Drop all patches as they have been merged or resolved upstream.

Enable nanobench packaged and passthru.tests.cmake-config tests.

Enable strictDeps and structuredAttrs.
---
 .../na/nanobench/fix-cmake-find_package.patch | 20 --------
 pkgs/by-name/na/nanobench/package.nix         | 50 +++++++++----------
 2 files changed, 23 insertions(+), 47 deletions(-)
 delete mode 100644 pkgs/by-name/na/nanobench/fix-cmake-find_package.patch

diff --git a/pkgs/by-name/na/nanobench/fix-cmake-find_package.patch b/pkgs/by-name/na/nanobench/fix-cmake-find_package.patch
deleted file mode 100644
index 5e307db09b3e..000000000000
--- a/pkgs/by-name/na/nanobench/fix-cmake-find_package.patch
+++ /dev/null
@@ -1,20 +0,0 @@
---- a/CMakeLists.txt 2026-02-25 19:30:35.568736249 -0800
-+++ b/CMakeLists.txt      2026-02-25 19:31:26.709567839 -0800
-@@ -124,6 +124,17 @@
-       DESTINATION ${INSTALL_CONFIGDIR}
-     )
-
-+    write_basic_package_version_file(
-+      "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
-+      VERSION 4.3.11
-+      COMPATIBILITY SameMajorVersion
-+    )
-+
-+    install(FILES
-+      "${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
-+      DESTINATION "${CMAKE_INSTALL_LIBDIR}/cmake/nanobench"
-+    )
-+
-     # Install headers
-     install(FILES src/include/nanobench.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
- else()
diff --git a/pkgs/by-name/na/nanobench/package.nix b/pkgs/by-name/na/nanobench/package.nix
index fd689b079761..df6e080050a4 100644
--- a/pkgs/by-name/na/nanobench/package.nix
+++ b/pkgs/by-name/na/nanobench/package.nix
@@ -4,47 +4,43 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  testers,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanobench";
-  version = "4.3.11";
+  version = "4.6.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "martinus";
     repo = "nanobench";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6OoVU31cNY0pIYpK/PdB9Qej+9IJo7+fHFQCTymBVrk=";
+    hash = "sha256-FN/w20icNirj3ah0l7FNvG8ooZcAaZCKVtag9Rv7nn8=";
   };
 
-  patches = [
-    # Missing header from a test file. Required for compiling as of gcc13. Patched in commit from master branch.
-    # Remove on next release.
-    (fetchpatch {
-      url = "https://github.com/martinus/nanobench/commit/e4327893194f06928012eb81cabc606c4e4791ac.patch";
-      hash = "sha256-vmpohg9TbIxT+p4JerWh/QBcZ3/+1gPSNf15sqW6leM=";
-    })
-
-    # Change cmake install directories to conventional locations. Patches from unmerged pull request.
-    # Remove when merged upstream.
-    (fetchpatch {
-      url = "https://github.com/martinus/nanobench/pull/98/commits/92c6995ccaebbda87fed13de8eaf3d135d1af0c0.patch";
-      hash = "sha256-JwCpwSRzV1qnwwcJIGEJWxthT4Vj12TXhAGG0bc8KGM=";
-    })
-    (fetchpatch {
-      url = "https://github.com/martinus/nanobench/pull/98/commits/17a1f0b598a09d399dd492c72bca5b48ad76c794.patch";
-      hash = "sha256-2lOD63qN7gywUQxrdSRVyddpzcQjjeWOrA3hqu7x+CY=";
-    })
-
-    # Drop when https://github.com/martinus/nanobench/pull/134 is merged
-    # This is a slice of what that PR provides, it makes it possible for packages to do "find_package"
-    ./fix-cmake-find_package.patch
-  ];
-
   nativeBuildInputs = [ cmake ];
 
-  passthru.updateScript = nix-update-script { };
+  doCheck = true;
+
+  cmakeFlags = [ (lib.cmakeBool "NANOBENCH_BUILD_TEST" finalAttrs.finalPackage.doCheck) ];
+
+  checkPhase = ''
+    runHook preCheck
+    ./nb
+    runHook postCheck
+  '';
+
+  passthru = {
+    tests.cmake-config = testers.hasCmakeConfigModules {
+      moduleNames = [ "nanobench" ];
+      package = finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Simple, fast, accurate single-header microbenchmarking functionality for C++11/14/17/20";
