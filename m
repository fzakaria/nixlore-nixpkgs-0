From: "Connor" <cspear1994@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] Run treefmt
Date: Thu, 16 Oct 2025 01:24:54 +0000
Message-ID: <452440.patch.68a648bad1b4@nixpkgs.nixlore.dev>
In-Reply-To: <452440@nixpkgs.nixlore.dev>
References: <452440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452440/commits/68a648bad1b4dd689c1bc8a51713a701f6692ee7
X-GitHub-Login: cspeardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vi/vintagestory-server/package.nix        | 25 +++++++++++++------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vi/vintagestory-server/package.nix b/pkgs/by-name/vi/vintagestory-server/package.nix
index 55585d5f327d..0185db834e58 100644
--- a/pkgs/by-name/vi/vintagestory-server/package.nix
+++ b/pkgs/by-name/vi/vintagestory-server/package.nix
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
 
@@ -29,8 +41,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     homepage = "https://vintagestory.at/";
-    description =
-      "Dedicated server for Vintage Story, an in-development indie sandbox game about innovation and exploration";
+    description = "Dedicated server for Vintage Story, an in-development indie sandbox game about innovation and exploration";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
     license = licenses.unfree;
