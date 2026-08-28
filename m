From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] openexr_2: drop
Date: Fri, 28 Aug 2026 18:01:28 +0000
Message-ID: <557460.patch.9e982dec2937@nixpkgs.nixlore.dev>
In-Reply-To: <557460@nixpkgs.nixlore.dev>
References: <557460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557460/commits/9e982dec29379f2894a0fc1bbd642cc26977e9d7
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the 2.x release has been unmaintained for a long time (since 2021) and
has many many known vulnerabilities.
---
 pkgs/development/libraries/openexr/2.nix      | 103 ------------------
 .../libraries/openexr/gcc-13.patch            |  25 -----
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   1 -
 4 files changed, 1 insertion(+), 129 deletions(-)
 delete mode 100644 pkgs/development/libraries/openexr/2.nix
 delete mode 100644 pkgs/development/libraries/openexr/gcc-13.patch

diff --git a/pkgs/development/libraries/openexr/2.nix b/pkgs/development/libraries/openexr/2.nix
deleted file mode 100644
index 145cac6d717e..000000000000
--- a/pkgs/development/libraries/openexr/2.nix
+++ /dev/null
@@ -1,103 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  zlib,
-  ilmbase,
-  fetchpatch,
-  cmake,
-  ctestCheckHook,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "openexr";
-  version = "2.5.10";
-
-  outputs = [
-    "bin"
-    "dev"
-    "out"
-    "doc"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "AcademySoftwareFoundation";
-    repo = "openexr";
-    rev = "v${version}";
-    hash = "sha256-xdC+T79ZQBx/XhuIXtP93Roj0N9lF+E65ReEKQ4kIsg=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "CVE-2021-45942.patch";
-      url = "https://github.com/AcademySoftwareFoundation/openexr/commit/11cad77da87c4fa2aab7d58dd5339e254db7937e.patch";
-      stripLen = 4;
-      extraPrefix = "OpenEXR/IlmImf/";
-      sha256 = "1wa2jn6sa0n3phaqvklnlbgk1bz60y756ad4jk4d757pzpnannsy";
-    })
-    (fetchpatch {
-      name = "CVE-2021-3933.patch";
-      url = "https://github.com/AcademySoftwareFoundation/openexr/commit/5db6f7aee79e3e75e8c3780b18b28699614dd08e.patch";
-      stripLen = 4;
-      extraPrefix = "OpenEXR/IlmImf/";
-      sha256 = "sha256-DrpldpNgN5pWKzIuuPIrynGX3EpP8YhJlu+lLfNFGxQ=";
-    })
-
-    # GCC 13 fixes
-    ./gcc-13.patch
-  ];
-
-  postPatch = ''
-    # tests are determined to use /var/tmp on unix
-    find . -name tmpDir.h | while read -r f ; do
-      substituteInPlace $f --replace '/var/tmp' "$TMPDIR"
-    done
-    # On slower machines this test can take more than the default 1500 seconds
-    echo 'set_tests_properties(OpenEXR.IlmImf PROPERTIES TIMEOUT 3000)' >> OpenEXR/IlmImfTest/CMakeLists.txt
-  '';
-
-  cmakeFlags = [
-    "-DCMAKE_CTEST_ARGUMENTS=--timeout;3600"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isStatic "-DCMAKE_SKIP_RPATH=ON";
-
-  nativeBuildInputs = [ cmake ];
-  nativeCheckInputs = [
-    ctestCheckHook
-  ];
-  propagatedBuildInputs = [
-    ilmbase
-    zlib
-  ];
-
-  # https://github.com/AcademySoftwareFoundation/openexr/issues/1400
-  # https://github.com/AcademySoftwareFoundation/openexr/issues/1281
-  doCheck = !stdenv.hostPlatform.isAarch32 && !stdenv.hostPlatform.isi686;
-
-  disabledTests = lib.optionals (stdenv.hostPlatform.isPower64 && stdenv.hostPlatform.isBigEndian) [
-    # https://github.com/AcademySoftwareFoundation/openexr/issues/222
-    "OpenEXR.IlmImf"
-  ];
-
-  meta = {
-    description = "High dynamic-range (HDR) image file format";
-    homepage = "https://www.openexr.com/";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.all;
-    knownVulnerabilities = [
-      "CVE-2021-3598: ImfDeepScanLineInputFile Out-of-Bounds Read"
-      "CVE-2021-3605: rleUncompress Out-of-Bounds Read"
-      "CVE-2021-3933: Integer Overflow Vulnerability in File Processing on 32-bit Systems"
-      "CVE-2021-23169: copyIntoFrameBuffer Heap Buffer Overflow Leading to Arbitrary Code Execution"
-      "CVE-2021-23215: DwaCompressor Integer Overflow Leads to Heap Buffer Overflow"
-      "CVE-2021-26260: DwaCompressor Integer Overflow Leading to Heap Buffer Overflow"
-      "CVE-2021-26945: Integer Overflow Leading to Heap Buffer Overflow"
-      "CVE-2023-5841: Heap Overflow in Scanline Deep Data Parsing"
-      "CVE-2024-31047: convert Function Denial of Service"
-      "CVE-2025-12495: EXR File Parsing Heap-based Buffer Overflow Remote Code Execution"
-      "CVE-2025-12839: EXR File Parsing Heap-based Buffer Overflow Remote Code Execution"
-      "CVE-2025-12840: EXR File Parsing Heap-based Buffer Overflow Remote Code Execution"
-      "CVE-2026-27622: CompositeDeepScanLine integer-overflow leads to heap OOB write"
-    ];
-  };
-}
diff --git a/pkgs/development/libraries/openexr/gcc-13.patch b/pkgs/development/libraries/openexr/gcc-13.patch
deleted file mode 100644
index 6264a8df2433..000000000000
--- a/pkgs/development/libraries/openexr/gcc-13.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 8aa103fe6e815514990e59708468eabc36f7f332 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?=C3=A9clairevoyant?=
- <848000+eclairevoyant@users.noreply.github.com>
-Date: Fri, 5 Jan 2024 18:12:16 -0500
-Subject: [PATCH] gcc13
-
----
- OpenEXR/IlmImf/ImfTiledMisc.cpp | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/OpenEXR/IlmImf/ImfTiledMisc.cpp b/OpenEXR/IlmImf/ImfTiledMisc.cpp
-index 06ea3144..749537d4 100644
---- a/OpenEXR/IlmImf/ImfTiledMisc.cpp
-+++ b/OpenEXR/IlmImf/ImfTiledMisc.cpp
-@@ -46,6 +46,7 @@
- #include <ImfTileDescription.h>
- #include <algorithm>
- #include <limits>
-+#include <cstdint>
- 
- #include "ImfNamespace.h"
- 
--- 
-2.42.0
-
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e1ebd074d89e..9e4e4caeebdd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1888,6 +1888,7 @@ mapAliases {
   opencolorio_1 = throw "'opencolorio_1' has been removed. Use opencolorio instead"; # Added 2026-01-03
   openconnect_gnutls = throw "'openconnect_gnutls' has been renamed to/replaced by 'openconnect'"; # Converted to throw 2025-10-27
   opendrop = throw "'opendrop' has been removed as it was unmaintained upstream"; # Added 2026-05-24
+  openexr_2 = throw "'openexr_2' has been removed as it was unmaintained upstream and had many known vulnerabilities. Consider migrating to 'openexr' (3.x) instead."; # Added 2026-08-28
   openexr_3 = throw "'openexr_3' has been renamed to/replaced by 'openexr'"; # Converted to throw 2025-10-27
   openexrid-unstable = throw "'openxrid-unstable' has been removed as it had several insecure dependencies and had minimal upstream maintainence"; # Added 2026-08-28
   opengfw = throw "'opengfw' has been removed because the upstream repository was deleted"; # Added 2026-03-16
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 22cfe067e556..739f5a24cb2d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6312,7 +6312,6 @@ with pkgs;
   opencv = opencv4;
 
   openexr = callPackage ../development/libraries/openexr/3.nix { };
-  openexr_2 = callPackage ../development/libraries/openexr/2.nix { };
 
   openstackclient = with python313Packages; toPythonApplication python-openstackclient;
   openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
