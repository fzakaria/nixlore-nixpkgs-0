From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yed: 3.25 -> 3.25.1
Date: Thu, 11 Sep 2025 06:00:21 +0000
Message-ID: <441971.patch.d4af14024a76@nixpkgs.nixlore.dev>
In-Reply-To: <441971@nixpkgs.nixlore.dev>
References: <441971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441971/commits/d4af14024a76c1ff0d07880806523a4dad6a965c
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ye/yed/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ye/yed/package.nix b/pkgs/by-name/ye/yed/package.nix
index 3fdce8e0b288..eba15200836f 100644
--- a/pkgs/by-name/ye/yed/package.nix
+++ b/pkgs/by-name/ye/yed/package.nix
@@ -8,14 +8,15 @@
   wrapGAppsHook3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "yEd";
-  version = "3.25";
+  version = "3.25.1";
 
+  # nixpkgs-update: no auto update
   src = fetchzip {
     # to update: archive https://www.yworks.com/resources/yed/demo/yEd-${version}.zip
-    url = "https://web.archive.org/web/20250212125159/https://www.yworks.com/resources/yed/demo/yEd-${version}.zip";
-    sha256 = "sha256-6Z24XmFPK+aomO7hImN4AdN08kjOsyn9PvHToyQj8sk=";
+    url = "https://web.archive.org/web/20250322075239/https://www.yworks.com/resources/yed/demo/yEd-3.25.1.zip";
+    sha256 = "sha256-CDciM2IW+nocbFMVmTXMWh2eYcDAMZ+lxsg/Rb7KRgo=";
   };
 
   nativeBuildInputs = [
@@ -42,9 +43,9 @@ stdenv.mkDerivation rec {
   '';
   dontWrapGApps = true;
 
-  meta = with lib; {
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+  meta = {
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     homepage = "https://www.yworks.com/products/yed";
     description = "Powerful desktop application that can be used to quickly and effectively generate high-quality diagrams";
     platforms = jre.meta.platforms;
