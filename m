From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcbeautify: build from source
Date: Tue, 20 Oct 2026 09:57:41 +0000
Message-ID: <576319.patch.9d0391ee286e@nixpkgs.nixlore.dev>
In-Reply-To: <576319@nixpkgs.nixlore.dev>
References: <576319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576319/commits/9d0391ee286ec551aac668850840499a24a77647
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: oh-my-pi (Claude Opus 5.5)
---
 pkgs/by-name/xc/xcbeautify/package.nix | 42 +++++++++++++++-----------
 1 file changed, 25 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/xc/xcbeautify/package.nix b/pkgs/by-name/xc/xcbeautify/package.nix
index 59b8895979d5..4e749f955d68 100644
--- a/pkgs/by-name/xc/xcbeautify/package.nix
+++ b/pkgs/by-name/xc/xcbeautify/package.nix
@@ -1,32 +1,37 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  unzip,
+  fetchFromGitHub,
+  swift,
+  swiftpm,
+  fetchSwiftPMDeps,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xcbeautify";
   version = "3.2.1";
 
-  src = fetchurl {
-    url = "https://github.com/cpisciotta/xcbeautify/releases/download/${version}/xcbeautify-${version}-${stdenv.hostPlatform.darwinArch}-apple-macosx.zip";
-    hash = lib.getAttr stdenv.hostPlatform.darwinArch {
-      arm64 = "sha256-7TKXLkG8OqGViPiw9KAgnvcMZjrWC79K2Eot5zNV1jc=";
-      x86_64 = "sha256-umXo78Lr6MbxM5Oq64ig/4SSeNlIDuFJav+qPbeBrG4=";
-    };
+  src = fetchFromGitHub {
+    owner = "cpisciotta";
+    repo = "xcbeautify";
+    tag = finalAttrs.version;
+    hash = "sha256-CfAj3/cjgvc2HBKoH9evF3Ou6DVHLJut7WctgWsPUJc=";
   };
 
-  nativeBuildInputs = [ unzip ];
+  nativeBuildInputs = [
+    swift
+    swiftpm
+  ];
 
-  unpackPhase = ''
-    unzip $src
-  '';
+  swiftpmDeps = fetchSwiftPMDeps {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-/rzS/7y3FJgcw/rRrpnnixZy1CDDok8dZt/Xtr2/JGw=";
+  };
 
   installPhase = ''
     runHook preInstall
 
-    install -D xcbeautify $out/bin/xcbeautify
+    install -D "$(swiftpmBinPath)/xcbeautify" "$out/bin/xcbeautify"
 
     runHook postInstall
   '';
@@ -34,10 +39,13 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Little beautifier tool for xcodebuild";
     homepage = "https://github.com/cpisciotta/xcbeautify";
+    changelog = "https://github.com/cpisciotta/xcbeautify/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
     mainProgram = "xcbeautify";
-    maintainers = with lib.maintainers; [ siddarthkay ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      siddarthkay
+      shgew
+    ];
   };
-}
+})
