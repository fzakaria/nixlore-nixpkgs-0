From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffeine: sign app bundle with stable identifier for TCC persistence
Date: Sat, 25 Jul 2026 15:59:28 +0000
Message-ID: <545653.patch.0eb2c86a7681@nixpkgs.nixlore.dev>
In-Reply-To: <545653@nixpkgs.nixlore.dev>
References: <545653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545653/commits/0eb2c86a76815e58c7672deb39adf76d5f6014f6
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous autoSignDarwinBinariesHook signed only the Mach-O binary
with an ad-hoc signature using the filename as the identifier, which
produced a linker-signed signature that macOS TCC (Accessibility
permissions) could not persist across rebuilds — every store-path
change invalidated the permission grant.

Replace it with rcodesign signing the complete app bundle, which reads
CFBundleIdentifier from Info.plist and uses it as a stable ad-hoc
signing identifier, sealing Info.plist and resources into the signature.
This lets Accessibility permissions persist across rebuilds.

Assisted-by: opencode (glm-5-2-nvfp4)
---
 pkgs/by-name/ca/caffeine/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caffeine/package.nix b/pkgs/by-name/ca/caffeine/package.nix
index 195baaae0a5c..07a0d5bd2dcd 100644
--- a/pkgs/by-name/ca/caffeine/package.nix
+++ b/pkgs/by-name/ca/caffeine/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   apple-sdk,
-  darwin,
+  rcodesign,
   xcbuildHook,
 }:
 
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     xcbuildHook
-    darwin.autoSignDarwinBinariesHook
+    rcodesign
   ];
 
   buildInputs = [
@@ -51,6 +51,10 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postFixup = ''
+    ${lib.getExe rcodesign} sign "$out/Applications/Caffeine.app"
+  '';
+
   meta = {
     description = "Don't let your Mac fall asleep";
     homepage = "https://intelliscapesolutions.com/apps/caffeine";
