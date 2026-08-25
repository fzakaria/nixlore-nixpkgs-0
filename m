From: "nolight132" <contact@nolight.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vicinae: 0.26.3 -> 0.27.0
Date: Tue, 25 Aug 2026 22:47:31 +0000
Message-ID: <556560.patch.f13e387d8844@nixpkgs.nixlore.dev>
In-Reply-To: <556560@nixpkgs.nixlore.dev>
References: <556560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556560/commits/f13e387d8844e82ca1edc3dc373c7ad5d99d4436
X-GitHub-Login: nolight132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

numen is now a required dependency: 0.27.0 links numen::numen
unconditionally for its new calculator backend.

Drop INSTALL_BROWSER_NATIVE_HOST: the option is deprecated and upstream
CMake no longer defines it, so passing it has no effect.

Diff: https://github.com/vicinaehq/vicinae/compare/v0.26.3...v0.27.0

Changelog: https://github.com/vicinaehq/vicinae/releases/tag/v0.27.0
---
 pkgs/by-name/vi/vicinae/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix
index f4fac9a6e68e..9f69ee24f4fa 100644
--- a/pkgs/by-name/vi/vicinae/package.nix
+++ b/pkgs/by-name/vi/vicinae/package.nix
@@ -13,6 +13,7 @@
   ninja,
   nodejs,
   npmHooks,
+  numen,
   pkg-config,
   qt6,
   stdenv,
@@ -24,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vicinae";
-  version = "0.26.3";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "vicinaehq";
     repo = "vicinae";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Of1YU59mj9BZwQi7lbj/+XGaCs+MTGFCZ12bgcNbEu0=";
+    hash = "sha256-64RsDvhlfGSJWqI7yeE47lL05octOSX5vIPrIh8SHZ8=";
   };
 
   apiDeps = fetchNpmDeps {
@@ -47,9 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
     "VICINAE_GIT_TAG" = "v${finalAttrs.version}";
     "VICINAE_PROVENANCE" = "nix";
     "INSTALL_NODE_MODULES" = "OFF";
-    "INSTALL_BROWSER_NATIVE_HOST" = "OFF";
     "USE_SYSTEM_CMARK_GFM" = "ON";
     "USE_SYSTEM_GLAZE" = "ON";
+    "USE_SYSTEM_NUMEN" = "ON";
     "USE_SYSTEM_KF6" = "ON";
     "USE_SYSTEM_QT_KEYCHAIN" = "ON";
     "BUNDLE_SOULVER_CORE" = "OFF";
@@ -81,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     libqalculate
     minizip
     nodejs
+    numen
     qt6.qtbase
     qt6.qtdeclarative
     qt6.qtimageformats
