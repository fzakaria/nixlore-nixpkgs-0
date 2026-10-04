From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reaper-reapack-extension: 1.2.5 -> 1.2.6, fix build with GCC 16
Date: Sun, 04 Oct 2026 21:24:32 +0000
Message-ID: <570291.patch.d8c4e51c7448@nixpkgs.nixlore.dev>
In-Reply-To: <570291@nixpkgs.nixlore.dev>
References: <570291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570291/commits/d8c4e51c7448e3d147264f1153c00ab228688470
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reaper-reapack-extension/darwin.nix  |  4 ++--
 pkgs/by-name/re/reaper-reapack-extension/linux.nix   | 12 ++++++++----
 pkgs/by-name/re/reaper-reapack-extension/package.nix |  2 +-
 3 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/re/reaper-reapack-extension/darwin.nix b/pkgs/by-name/re/reaper-reapack-extension/darwin.nix
index d8fedc11f106..a450867ab1d7 100644
--- a/pkgs/by-name/re/reaper-reapack-extension/darwin.nix
+++ b/pkgs/by-name/re/reaper-reapack-extension/darwin.nix
@@ -13,8 +13,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     meta
     ;
   src = fetchurl {
-    url = "https://github.com/cfillion/reapack/releases/download/v${finalAttrs.version}/reaper_reapack-arm64.dylib";
-    hash = "sha256-eFKEUuTUWE4Wp/vWVrvTbK78U6TicvRXSWggVAH2Og4=";
+    url = "https://codeberg.org/cfillion/reapack/releases/download/v${finalAttrs.version}/reaper_reapack-arm64.dylib";
+    hash = "sha256-x2cPOy5AW5A31JsZQaTYw3Yv/zJs7MDFisT67KFx8Hs=";
   };
 
   dontUnpack = true;
diff --git a/pkgs/by-name/re/reaper-reapack-extension/linux.nix b/pkgs/by-name/re/reaper-reapack-extension/linux.nix
index 04fd22b25267..8a226f42e805 100644
--- a/pkgs/by-name/re/reaper-reapack-extension/linux.nix
+++ b/pkgs/by-name/re/reaper-reapack-extension/linux.nix
@@ -1,9 +1,10 @@
 {
+  lib,
   boost,
   catch2_3,
   cmake,
   curl,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   git,
   libxml2,
   openssl,
@@ -25,11 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     meta
     ;
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "cfillion";
     repo = "reapack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RhXAjTNAJegeCJaYkvwJedZrXRA92dQ0EeHJr9ngeCg=";
+    hash = "sha256-M1EUBksCCcGD6zRT0Kr32t+inyKMieGR/y+KGxt/qrc=";
     fetchSubmodules = true;
   };
 
@@ -52,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
-  cmakeFlags = [ "-Wno-dev" ];
+  cmakeFlags = [
+    "-Wno-author"
+    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
+  ];
 
 })
diff --git a/pkgs/by-name/re/reaper-reapack-extension/package.nix b/pkgs/by-name/re/reaper-reapack-extension/package.nix
index 1c40ddc28e9c..231aeec0c88f 100644
--- a/pkgs/by-name/re/reaper-reapack-extension/package.nix
+++ b/pkgs/by-name/re/reaper-reapack-extension/package.nix
@@ -8,7 +8,7 @@ let
 in
 callPackage p {
   pname = "reaper-reapack-extension";
-  version = "1.2.5";
+  version = "1.2.6";
   meta = {
     description = "Package manager for REAPER";
     homepage = "https://reapack.com/";
