From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] darktable: modernize
Date: Mon, 07 Dec 2026 01:33:15 +0000
Message-ID: <598544.patch.bb311e0f101c@nixpkgs.nixlore.dev>
In-Reply-To: <598544@nixpkgs.nixlore.dev>
References: <598544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598544/commits/bb311e0f101cde11a58711837aa941ac788d6a31
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things done:
- `rec` -> `finalAttrs`
- enabling `strictDeps` + `structuredAttrs`
- fixing all the cmake flags
---
 pkgs/by-name/da/darktable/package.nix | 23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index ffca73acc92c..b40f879a5542 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -65,12 +65,14 @@
 let
   pugixml-shared = pugixml.override { shared = true; };
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   version = "5.6.2";
   pname = "darktable";
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchurl {
-    url = "https://github.com/darktable-org/darktable/releases/download/release-${version}/darktable-${version}.tar.xz";
+    url = "https://github.com/darktable-org/darktable/releases/download/release-${finalAttrs.version}/darktable-${finalAttrs.version}.tar.xz";
     hash = "sha256-0tqSxnBAHTULV2Qx8h5YvuQDSOH1B4IBqKG4wnBYWDQ=";
   };
 
@@ -134,19 +136,20 @@ stdenv.mkDerivation rec {
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
   cmakeFlags = [
-    # Prevents -march=native.
-    "-DBINARY_PACKAGE_BUILD=1"
-    "-DBUILD_USERMANUAL=False"
-    "-DRAWSPEED_MARCH=-mtune=generic"
+    # Prevents architecture-specific optimizations.
+    (lib.cmakeBool "BINARY_PACKAGE_BUILD" true)
+    (lib.cmakeFeature "RAWSPEED_MARCH" "-mtune=generic")
+    # Ensure we always use nixpkgs' versions of libraw and lua
     (lib.cmakeBool "DONT_USE_INTERNAL_LIBRAW" true)
+    (lib.cmakeBool "DONT_USE_INTERNAL_LUA" true)
   ]
   ++ lib.optionals withAi [
     (lib.cmakeBool "USE_AI" true)
     (lib.cmakeBool "ONNXRUNTIME_OFFLINE" true)
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DUSE_COLORD=OFF"
-    "-DUSE_KWALLET=OFF"
+    (lib.cmakeBool "USE_COLORD" false)
+    (lib.cmakeBool "USE_KWALLET" false)
   ];
 
   # darktable changed its rpath handling in commit
@@ -191,7 +194,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Virtual lighttable and darkroom for photographers";
     homepage = "https://www.darktable.org";
-    changelog = "https://github.com/darktable-org/darktable/releases/tag/release-${version}";
+    changelog = "https://github.com/darktable-org/darktable/releases/tag/release-${finalAttrs.version}";
     mainProgram = "darktable";
     license = lib.licenses.gpl3Plus;
     platforms = with lib.platforms; linux ++ darwin;
@@ -201,4 +204,4 @@ stdenv.mkDerivation rec {
       freyacodes
     ];
   };
-}
+})
