From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] medfile: 5.0.0 -> 6.0.1, fix fetcher
Date: Sat, 27 Dec 2025 17:07:14 +0000
Message-ID: <474599.patch.3cc869339c62@nixpkgs.nixlore.dev>
In-Reply-To: <474599@nixpkgs.nixlore.dev>
References: <474599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474599/commits/3cc869339c623fad61550cb1196a63f85169edff
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fixes build with gcc 15
- fixed the fetcher to correctly fetch the source tarball
- removed now-unnecessary substitutes
---
 .../development/libraries/medfile/default.nix | 25 +++++++++----------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/libraries/medfile/default.nix b/pkgs/development/libraries/medfile/default.nix
index 8f76a9676b5e..b3624f93dd3c 100644
--- a/pkgs/development/libraries/medfile/default.nix
+++ b/pkgs/development/libraries/medfile/default.nix
@@ -8,11 +8,19 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "medfile";
-  version = "5.0.0";
+  version = "6.0.1";
 
   src = fetchurl {
-    url = "https://files.salome-platform.org/Salome/medfile/med-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-Jn520MZ+xRwQ4xmUhOwVCLqo1e2EXGKK32YFKdzno9Q=";
+    url = "https://files.salome-platform.org/Salome/medfile/med-${finalAttrs.version}.tar.gz";
+    hash = "sha256-+PHtxodLxI2PPk6L4c9zee0xhybYq8aAToXoIVVbH6g=";
+
+    # salome uses tiger-protect-waf (https://faq.o2switch.fr/cpanel/o2switch/tiger-protect-waf/),
+    # which blocks Nixpkgs's custom UA, 403 otherwise
+    # OpenSUSE does the same: https://github.com/bmwiedemann/openSUSE/blob/08303e6e850f0de37bfabbd184dae73009f3038b/packages/m/med-tools/med-tools.spec#L32
+    curlOptsList = [
+      "--user-agent"
+      "MozillaFirefox (really Nixpkgs, see https://github.com/NixOS/nixpkgs/pull/474599)"
+    ];
   };
 
   outputs = [
@@ -21,16 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
-  postPatch = ''
-    # Patch cmake and source files to work with hdf5
-    substituteInPlace config/cmake_files/medMacros.cmake --replace-fail \
-      "IF (NOT HDF_VERSION_MAJOR_REF EQUAL 1 OR NOT HDF_VERSION_MINOR_REF EQUAL 12 OR NOT HDF_VERSION_RELEASE_REF GREATER 0)" \
-      "IF (HDF5_VERSION VERSION_LESS 1.12.0)"
-    substituteInPlace src/*/*.c --replace-warn \
-      "#if H5_VERS_MINOR > 12" \
-      "#if H5_VERS_MINOR > 14"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
     # Some medfile test files #define _a, which
     # breaks system header files that use _a as a function parameter
     substituteInPlace tests/c/*.c \
