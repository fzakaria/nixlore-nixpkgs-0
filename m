From: "Jeffrey Allan" <195243343+jeff-oomu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] macdown-se: format with treefmt and enable strictDeps, __structuredAttrs
Date: Sun, 20 Sep 2026 18:00:23 +0000
Message-ID: <565297.patch.c00dee35c9e9@nixpkgs.nixlore.dev>
In-Reply-To: <565297@nixpkgs.nixlore.dev>
References: <565297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565297/commits/c00dee35c9e9b7da45a7b4fef18f235f0e11ccc3
X-GitHub-Login: jeff-oomu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macdown-se/package.nix | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ma/macdown-se/package.nix b/pkgs/by-name/ma/macdown-se/package.nix
index 43acca162b18..adabe4437e1d 100644
--- a/pkgs/by-name/ma/macdown-se/package.nix
+++ b/pkgs/by-name/ma/macdown-se/package.nix
@@ -1,15 +1,16 @@
-{ lib
-, stdenvNoCC
-, fetchurl
-, undmg
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "macdown-se";
   version = "1.0.0";
 
   src = fetchurl {
-    url = "https://github.com/eldris-io/macdown-se/releases/download/v${version}/MacDown-SE-${version}.dmg";
+    url = "https://github.com/eldris-io/macdown-se/releases/download/v${finalAttrs.version}/MacDown-SE-${finalAttrs.version}.dmg";
     hash = "sha256-gYScYvQnRf9SCtqjA+Da+jg+5qPqfChc0kCAvtrLBjE=";
   };
 
@@ -17,6 +18,9 @@ stdenvNoCC.mkDerivation rec {
 
   sourceRoot = ".";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   installPhase = ''
     runHook preInstall
     mkdir -p "$out/Applications"
@@ -27,7 +31,7 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Open-source Markdown editor for Apple Silicon";
     longDescription = ''
       MacDown SE is the native Apple Silicon continuation of the classic
@@ -35,9 +39,9 @@ stdenvNoCC.mkDerivation rec {
       Protocol (MCP) server integration and AppKit performance.
     '';
     homepage = "https://github.com/eldris-io/macdown-se";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     platforms = [ "aarch64-darwin" ];
-    maintainers = with maintainers; [ ];
+    maintainers = [ ];
     mainProgram = "macdown-se";
   };
-}
+})
