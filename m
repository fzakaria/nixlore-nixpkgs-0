From: "samoht9277" <totobighouse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Applied formatting.
Date: Wed, 15 Oct 2025 17:40:53 +0000
Message-ID: <452323.patch.bd957050663e@nixpkgs.nixlore.dev>
In-Reply-To: <452323@nixpkgs.nixlore.dev>
References: <452323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452323/commits/bd957050663e6c7c7cdc7a4250d647b93b1e31fa
X-GitHub-Login: samoht9277
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ethrex-bin/package.nix | 41 ++++++++++++++++++--------
 1 file changed, 29 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/et/ethrex-bin/package.nix b/pkgs/by-name/et/ethrex-bin/package.nix
index e6f36d671fa4..b34c235984b5 100644
--- a/pkgs/by-name/et/ethrex-bin/package.nix
+++ b/pkgs/by-name/et/ethrex-bin/package.nix
@@ -1,27 +1,36 @@
-{ lib, stdenvNoCC, fetchurl }:
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+}:
 
 let
   version = "3.0.0";
 
   urls = {
-    "x86_64-linux".plain   = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-linux_x86_64";
-    "aarch64-linux".plain  = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-linux_aarch64";
-    "aarch64-darwin".plain = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-macos_aarch64";
+    "x86_64-linux".plain =
+      "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-linux_x86_64";
+    "aarch64-linux".plain =
+      "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-linux_aarch64";
+    "aarch64-darwin".plain =
+      "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-macos_aarch64";
   };
 
   hashes = {
-    "x86_64-linux".plain   = "sha256-Vg6jwBj5jrSAsb7nn04G/HEKhQyX8sICjmmPMpkIHTI=";
-    "aarch64-linux".plain  = "sha256-8ML5R6EvvYbnfxCRG5mqgNqY/vkl1iEOdoEHKF4BaX8=";
+    "x86_64-linux".plain = "sha256-Vg6jwBj5jrSAsb7nn04G/HEKhQyX8sICjmmPMpkIHTI=";
+    "aarch64-linux".plain = "sha256-8ML5R6EvvYbnfxCRG5mqgNqY/vkl1iEOdoEHKF4BaX8=";
     "aarch64-darwin".plain = "sha256-dMoRtiJOCLV2B4coLrSLkYdEkTKsvbJGzmv049UpBhY=";
   };
 
   sys = stdenvNoCC.hostPlatform.system;
 
-  _ = if !(lib.hasAttr sys urls) then
-        throw "ethrex-bin ${version}: platform ${sys} not supported (supported: ${builtins.concatStringsSep ", " (builtins.attrNames urls)})"
-      else null;
+  _ =
+    if !(lib.hasAttr sys urls) then
+      throw "ethrex-bin ${version}: platform ${sys} not supported (supported: ${builtins.concatStringsSep ", " (builtins.attrNames urls)})"
+    else
+      null;
 
-  srcUrl  = urls.${sys}.plain;
+  srcUrl = urls.${sys}.plain;
   srcHash = hashes.${sys}.plain;
 
 in
@@ -29,7 +38,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ethrex-bin";
   inherit version;
 
-  src = fetchurl { url = srcUrl; sha256 = srcHash; };
+  src = fetchurl {
+    url = srcUrl;
+    sha256 = srcHash;
+  };
   dontUnpack = true;
 
   installPhase = ''
@@ -57,6 +69,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = builtins.attrNames urls;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     changelog = "https://github.com/lambdaclass/ethrex/releases/tag/v${version}";
-    maintainers = with maintainers; [ samoht9277 klaus993 juanbono lferrigno ];
+    maintainers = with maintainers; [
+      samoht9277
+      klaus993
+      juanbono
+      lferrigno
+    ];
   };
 })
