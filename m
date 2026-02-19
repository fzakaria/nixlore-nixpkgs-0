From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ettercap: add versionCheckHook
Date: Thu, 19 Feb 2026 08:01:11 +0000
Message-ID: <492005.patch.af990ed1f042@nixpkgs.nixlore.dev>
In-Reply-To: <492005@nixpkgs.nixlore.dev>
References: <492005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492005/commits/af990ed1f0429083f54fd5e5501c8827608a2c1c
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also remove obsolete NIX_CFLAGS_COMPILE
---
 pkgs/by-name/et/ettercap/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
index d7d001ba6b33..fc5377e5190f 100644
--- a/pkgs/by-name/et/ettercap/package.nix
+++ b/pkgs/by-name/et/ettercap/package.nix
@@ -19,6 +19,7 @@
   pango,
   pcre2,
   pkg-config,
+  versionCheckHook,
   zlib,
 }:
 
@@ -40,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     flex
     pkg-config
+    versionCheckHook
   ];
 
   buildInputs = [
@@ -59,6 +61,9 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   preConfigure = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail /etc \$\{INSTALL_PREFIX\}/etc \
@@ -70,9 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     "-DGTK3_GLIBCONFIG_INCLUDE_DIR=${glib.out}/lib/glib-2.0/include"
   ];
 
-  # TODO: Remove after the next release (0.8.4 should work without this):
-  env.NIX_CFLAGS_COMPILE = toString [ "-I${harfbuzz.dev}/include/harfbuzz" ];
-
   meta = {
     description = "Comprehensive suite for man in the middle attacks";
     longDescription = ''
@@ -86,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/Ettercap/ettercap/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
+    mainProgram = "ettercap";
     maintainers = with lib.maintainers; [
       pSub
       makefu
