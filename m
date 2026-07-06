From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] sdrangel: various refactors
Date: Mon, 06 Jul 2026 16:31:23 +0000
Message-ID: <539009.patch.836c3d1d225c@nixpkgs.nixlore.dev>
In-Reply-To: <539009@nixpkgs.nixlore.dev>
References: <539009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539009/commits/836c3d1d225cfff4936b0ebc7d64ca79927b277e
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- enable `__structuredAttrs` && `strictDeps`
- use `lib.cmake{Bool,Feature}` in `cmakeFlags`
- add `nix-update-script`,
---
 pkgs/by-name/sd/sdrangel/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sd/sdrangel/package.nix b/pkgs/by-name/sd/sdrangel/package.nix
index b7556ca17be5..a93b8ddab524 100644
--- a/pkgs/by-name/sd/sdrangel/package.nix
+++ b/pkgs/by-name/sd/sdrangel/package.nix
@@ -43,6 +43,7 @@
   uhd,
   zlib,
   withSDRplay ? false,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-rdPXqA0ySnqh/rlMlfcDLyAd6egbggWHrRQRnXeQPFM=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
     ninja
@@ -116,14 +120,16 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withSDRplay [ sdrplay ];
 
   cmakeFlags = [
-    "-DAPT_DIR=${aptdec}"
-    "-DDAB_DIR=${dab_lib}"
-    "-DSGP4_DIR=${sgp4}"
-    "-DSOAPYSDR_DIR=${soapysdr-with-plugins}"
+    (lib.cmakeFeature "APT_DIR" aptdec.outPath)
+    (lib.cmakeFeature "DAB_DIR" dab_lib.outPath)
+    (lib.cmakeFeature "SGP4_DIR" sgp4.outPath)
+    (lib.cmakeFeature "SOAPYSDR_DIR" soapysdr-with-plugins.outPath)
+    (lib.cmakeBool "ENABLE_QT6" true)
     "-Wno-dev"
-    "-DENABLE_QT6=ON"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Software defined radio (SDR) software";
     homepage = "https://github.com/f4exb/sdrangel";
