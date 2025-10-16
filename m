From: "Connor" <cspear1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] Change wrapper to use meta.mainProgram and --add-flags instead of --append-flags
Date: Thu, 16 Oct 2025 01:24:51 +0000
Message-ID: <452440.patch.0fdbe8f3a647@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440/commits/0fdbe8f3a647d846cdfcaefbe93276e8d093fb29
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vi/vintagestory-server/package.nix        | 29 ++++++-------------
 1 file changed, 9 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory-server/package.nix b/pkgs/by-name/vi/vintagestory-server/package.nix
index db4cce204be9..55585d5f327d 100644
--- a/pkgs/by-name/vi/vintagestory-server/package.nix
+++ b/pkgs/by-name/vi/vintagestory-server/package.nix
@@ -1,29 +1,17 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoPatchelfHook,
-  dotnet-runtime_8,
-  makeWrapper,
-}:
+{ lib, stdenv, fetchurl, autoPatchelfHook, dotnet-runtime_8, makeWrapper }:
 
 stdenv.mkDerivation rec {
   pname = "vintagestory-server";
   version = "1.21.5";
 
   src = fetchurl {
-    url = "https://cdn.vintagestory.at/gamefiles/stable/vs_server_linux-x64_${version}.tar.gz";
+    url =
+      "https://cdn.vintagestory.at/gamefiles/stable/vs_server_linux-x64_${version}.tar.gz";
     hash = "sha256-Js9l53S2156whJlV/D3m0id+lDerEfsQaMotWJ0sygM=";
   };
 
-  nativeBuildInputs = [
-    autoPatchelfHook
-    makeWrapper
-  ];
-  buildInputs = [
-    stdenv.cc.cc.lib
-    dotnet-runtime_8
-  ];
+  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
+  buildInputs = [ stdenv.cc.cc.lib dotnet-runtime_8 ];
 
   sourceRoot = ".";
 
@@ -33,15 +21,16 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp -r * $out/
 
-    makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/vintagestory-server" \
-      --append-flags "$out/VintagestoryServer.dll"
+    makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/${meta.mainProgram}" \
+      --add-flags "$out/VintagestoryServer.dll"
 
     runHook postInstall
   '';
 
   meta = with lib; {
     homepage = "https://vintagestory.at/";
-    description = "Dedicated server for Vintage Story, an in-development indie sandbox game about innovation and exploration";
+    description =
+      "Dedicated server for Vintage Story, an in-development indie sandbox game about innovation and exploration";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
     license = licenses.unfree;
