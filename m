From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synology-cloud-sync-decryption-tool: use stdenv mkDerivation
Date: Wed, 23 Jul 2025 23:35:36 +0000
Message-ID: <427909.patch.bc2e4e47deb3@nixpkgs.nixlore.dev>
In-Reply-To: <427909@nixpkgs.nixlore.dev>
References: <427909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427909/commits/bc2e4e47deb34068233b1292f94ac3cf56480897
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sy/synology-cloud-sync-decryption-tool/package.nix    | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/synology-cloud-sync-decryption-tool/package.nix b/pkgs/by-name/sy/synology-cloud-sync-decryption-tool/package.nix
index 24dbcefe6045..62db0dfe9650 100644
--- a/pkgs/by-name/sy/synology-cloud-sync-decryption-tool/package.nix
+++ b/pkgs/by-name/sy/synology-cloud-sync-decryption-tool/package.nix
@@ -1,12 +1,13 @@
 {
   lib,
   writeScript,
+  stdenv,
   qt5,
   fetchurl,
   autoPatchelfHook,
 }:
 
-qt5.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "synology-cloud-sync-decryption-tool";
   version = "027";
 
@@ -15,7 +16,10 @@ qt5.mkDerivation rec {
     sha256 = "sha256-EWxADvkfhnMwHIauJj3pH6SvSkkrc4cwAhsf1pWOOWQ=";
   };
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    qt5.wrapQtAppsHook
+  ];
 
   installPhase = ''
     runHook preInstall
