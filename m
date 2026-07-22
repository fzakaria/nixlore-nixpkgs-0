From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayvr: 26.2.1 -> 26.7.1
Date: Wed, 22 Jul 2026 18:53:17 +0000
Message-ID: <544641.patch.7ba1ff4f8caa@nixpkgs.nixlore.dev>
In-Reply-To: <544641@nixpkgs.nixlore.dev>
References: <544641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544641/commits/7ba1ff4f8caaac723693b5a527023e4e207bb426
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wayvr-org/wayvr/releases/tag/v26.7.0
https://github.com/wayvr-org/wayvr/releases/tag/v26.7.1

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit a96dd43b01d911e8d4c12b93e61df27c79dccdbd)
---
 pkgs/by-name/wa/wayvr/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index 1272aa1af426..dab03ad22a39 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -1,5 +1,6 @@
 {
   alsa-lib,
+  dav1d,
   dbus,
   fetchFromGitHub,
   lib,
@@ -25,16 +26,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wayvr";
-  version = "26.2.1";
+  version = "26.7.1";
 
   src = fetchFromGitHub {
     owner = "wlx-team";
     repo = "wayvr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v1Wkelru825KV+ciXD9esLq39oTyMm/Z4rRbN+jjviY=";
+    hash = "sha256-SdHN3jDe2QJaRORy452RP7kTMxPOZOB/yjpApUOLhRU=";
   };
 
-  cargoHash = "sha256-d6iRaOHq+4j90L76bx7+EwCLOY4MxPeqm3ELJ5H9O+8=";
+  cargoHash = "sha256-eGmlFtlorKG7uygLer3UW6ERLQzdugoYyXVSC2sFh+k=";
 
   nativeBuildInputs = [
     pkg-config
@@ -43,6 +44,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     alsa-lib
+    dav1d
     dbus
     libx11
     libxext
@@ -78,6 +80,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     install -D wayvr/wayvr.desktop -t $out/share/applications
     install -D wayvr/wayvr.svg -t $out/share/icons/hicolor/scalable/apps
+
+    rm $out/bin/prost_build
   '';
 
   passthru = {
