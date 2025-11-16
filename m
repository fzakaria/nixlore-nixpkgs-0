From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] swt: Use R- prefix in fullVersion
Date: Sun, 16 Nov 2025 14:25:19 +0000
Message-ID: <462254.patch.4c577755a173@nixpkgs.nixlore.dev>
In-Reply-To: <462254@nixpkgs.nixlore.dev>
References: <462254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462254/commits/4c577755a173f3d6af4be4cc418acf271aa25677
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swt/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index 309ddba5a0e6..a2eda1c351bb 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -12,7 +12,7 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "swt";
   version = "4.34";
-  fullVersion = "${finalAttrs.version}-202411201800";
+  fullVersion = "R-${finalAttrs.version}-202411201800";
 
   hardeningDisable = [ "format" ];
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     in
     assert srcMetadata != null;
     fetchzip {
-      url = "https://archive.eclipse.org/eclipse/downloads/drops4/R-${finalAttrs.fullVersion}/swt-${finalAttrs.version}-${srcMetadata.platform}.zip";
+      url = "https://archive.eclipse.org/eclipse/downloads/drops4/${finalAttrs.fullVersion}/swt-${finalAttrs.version}-${srcMetadata.platform}.zip";
       inherit (srcMetadata) hash;
       stripRoot = false;
       postFetch =
