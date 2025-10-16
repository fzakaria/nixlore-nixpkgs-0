From: "Connor" <cspear1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] Run treefmt Fix wrapper of main executable
Date: Thu, 16 Oct 2025 01:24:46 +0000
Message-ID: <452440.patch.b110e3552e60@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440/commits/b110e3552e601e9f1490172bfa1332b8064360c8
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vintagestory-server.nix                   | 29 +++++++++++++------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
index a2a407366fc4..69b756d4767e 100644
--- a/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
+++ b/pkgs/by-name/vi/vintagestory-server/vintagestory-server.nix
@@ -1,17 +1,29 @@
-{ lib, stdenv, fetchurl, autoPatchelfHook, dotnet-runtime_8, makeWrapper }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dotnet-runtime_8,
+  makeWrapper,
+}:
 
 stdenv.mkDerivation rec {
   pname = "vintagestory-server";
   version = "1.21.5";
 
   src = fetchurl {
-    url =
-      "https://cdn.vintagestory.at/gamefiles/stable/vs_server_linux-x64_${version}.tar.gz";
+    url = "https://cdn.vintagestory.at/gamefiles/stable/vs_server_linux-x64_${version}.tar.gz";
     hash = "sha256-Js9l53S2156whJlV/D3m0id+lDerEfsQaMotWJ0sygM=";
   };
 
-  nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
-  buildInputs = [ stdenv.cc.cc.lib dotnet-runtime_8 ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+  buildInputs = [
+    stdenv.cc.cc.lib
+    dotnet-runtime_8
+  ];
 
   sourceRoot = ".";
 
@@ -21,7 +33,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     cp -r * $out/
 
-    makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/vintagestory-server" ...
+    makeWrapper '${lib.getExe dotnet-runtime_8}' "$out/bin/vintagestory-server" --append-flags "$out/VintagestoryServer.dll"
 
     chmod +x $out/bin/vintagestory-server
 
@@ -31,10 +43,9 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = {
+  meta = with lib; {
     homepage = "https://vintagestory.at/";
-    description =
-      "Dedicated server for Vintage Story, an in-development indie sandbox game about innovation and exploration";
+    description = "Dedicated server for Vintage Story, an in-development indie sandbox game about innovation and exploration";
     platforms = [ "x86_64-linux" ];
     license = licenses.unfree;
     mainProgram = "VintageStoryServer";
