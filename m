From: "Alex Ionescu" <github@ionescu.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libfprint-2-tod1-broadcom: 5.12.018 -> 5.15.285-5.15.010.0; update source url; add aionescu as maintainer
Date: Wed, 07 Jan 2026 20:33:38 +0000
Message-ID: <477859.patch.52951341f025@nixpkgs.nixlore.dev>
In-Reply-To: <477859@nixpkgs.nixlore.dev>
References: <477859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477859/commits/52951341f025875448f3dfe8585c0fe3d235f30c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f36f0ffd8f49091baa1aa37271035ea83e04c95)
---
 .../li/libfprint-2-tod1-broadcom/package.nix  | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
index 0f4406ff402c..483abdd31b61 100644
--- a/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
+++ b/pkgs/by-name/li/libfprint-2-tod1-broadcom/package.nix
@@ -1,10 +1,10 @@
 {
   autoPatchelfHook,
-  fetchzip,
+  fetchgit,
   lib,
   libfprint-tod,
   openssl,
-  patchelfUnstable, # have to use patchelfUnstable to support --rename-dynamic-symbols
+  patchelfUnstable,
   stdenv,
 }:
 
@@ -13,13 +13,13 @@
 #   * https://github.com/NixOS/nixpkgs/pull/260715
 let
   pname = "libfprint-2-tod1-broadcom";
-  version = "5.12.018";
+  version = "5.15.285-5.15.010.0";
 
-  src = fetchzip {
-    url = "http://dell.archive.canonical.com/updates/pool/public/libf/${pname}/${pname}_${version}.orig.tar.gz";
-    hash = "sha256-0C2PpYpEJNrU+8NT95w4QV0J5nHQisMY94Czw3jQOzw=";
-    pname = "${pname}-unpacked";
-    inherit version;
+  src = fetchgit {
+    url = "git://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/";
+    branchName = "ubuntu/latest";
+    rev = "4372071d7296f40050b67e62ab256db71bd9ea30";
+    hash = "sha256-zJiRos0SrU1FxX8SfEnIv0cVy3snkRuTWaLy+MywF+Q=";
   };
 
   wrapperLibName = "wrapper-lib.so";
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     autoPatchelfHook
-    patchelfUnstable
+    patchelfUnstable # have to use patchelfUnstable to support --rename-dynamic-symbols
   ];
 
   installPhase = ''
@@ -81,10 +81,13 @@ stdenv.mkDerivation {
   passthru.driverPath = "/lib/libfprint-2/tod-1";
 
   meta = {
-    description = "Broadcom driver module for libfprint-2-tod Touch OEM Driver (from Dell)";
-    homepage = "http://dell.archive.canonical.com/updates/pool/public/libf/libfprint-2-tod1-broadcom/";
+    description = "Broadcom driver module for libfprint-2-tod Touch OEM Driver for Dell ControlVault v3";
+    homepage = "https://git.launchpad.net/~oem-solutions-engineers/libfprint-2-tod1-broadcom/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ pitkling ];
+    maintainers = with lib.maintainers; [
+      aionescu
+      pitkling
+    ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
