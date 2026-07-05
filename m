From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vcv-rack: fix version
Date: Sun, 05 Jul 2026 04:21:15 +0000
Message-ID: <538572.patch.99baba848fb6@nixpkgs.nixlore.dev>
In-Reply-To: <538572@nixpkgs.nixlore.dev>
References: <538572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538572/commits/99baba848fb6a3833b13111b06cf494e14ef1aa3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6a76137b96a25c8823f4ad6a88fda1b83b6d94e)
---
 pkgs/by-name/vc/vcv-rack/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vc/vcv-rack/package.nix b/pkgs/by-name/vc/vcv-rack/package.nix
index a30c5ddb7968..97f4e51cab15 100644
--- a/pkgs/by-name/vc/vcv-rack/package.nix
+++ b/pkgs/by-name/vc/vcv-rack/package.nix
@@ -31,6 +31,7 @@
   stdenv,
   wrapGAppsHook3,
   zstd,
+  versionCheckHook,
 }:
 
 let
@@ -208,6 +209,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         "LightButton<VCVBezelBig, VCVBezelLightBig<WhiteLight>>" \
         "struct rack::componentlibrary::LightButton<VCVBezelBig, VCVBezelLightBig<WhiteLight>>"
+
+    # Set RACK_VERSION to avoid git describe, which fails in the Nix build sandbox.
+    substituteInPlace Makefile \
+      --replace-fail 'RACK_VERSION ?= $' 'RACK_VERSION ?= ${finalAttrs.version}#$'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     # Fix reference to zenity
@@ -218,7 +223,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '__yield();' 'asm volatile("yield");'
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # * Set VERSION from finalAttrs to avoid build using git to determine version
     # * Darwin needs to build the dist target, which builds the .app container,
     #   yet we want to exclude the documentation from dist target.
     # * Skip stripping the binary to avoid "unsupported load command" error, which
@@ -226,7 +230,6 @@ stdenv.mkDerivation (finalAttrs: {
     # * Replace path to Fundamental module with path to produced build artifact
     #   to avoid downloading a pre-compiled version
     substituteInPlace Makefile \
-      --replace-fail 'VERSION ?= $' 'VERSION ?= ${finalAttrs.version}#$' \
       --replace-fail 'DIST_HTML :=' '#DIST_HTML :=' \
       --replace-fail '$(STRIP)' '#$(STRIP)' \
       --replace-fail 'FUNDAMENTAL_FILENAME := Fundamental' 'FUNDAMENTAL_FILENAME := plugins/Fundamental/dist/Fundamental'
@@ -348,6 +351,9 @@ stdenv.mkDerivation (finalAttrs: {
         --add-flags "-s $out/Applications/'VCV Rack ${lib.versions.major finalAttrs.version} Free.app'/Contents/Resources"
     '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Open-source virtual modular synthesizer";
     homepage = "https://vcvrack.com/";
