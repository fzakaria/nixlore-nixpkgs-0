From: "Franz Bettag" <franz@bett.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vapor: fix formatting issues
Date: Sat, 06 Sep 2025 00:33:56 +0000
Message-ID: <440549.patch.e1da39ae5d82@nixpkgs.nixlore.dev>
In-Reply-To: <440549@nixpkgs.nixlore.dev>
References: <440549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440549/commits/e1da39ae5d82bee5b5dd11111f027e55576e0dd3
X-GitHub-Login: fbettag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove trailing whitespace to satisfy treefmt checks
---
 pkgs/by-name/va/vapor/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/va/vapor/package.nix b/pkgs/by-name/va/vapor/package.nix
index e54d780356d7..1627dbf3a6c6 100644
--- a/pkgs/by-name/va/vapor/package.nix
+++ b/pkgs/by-name/va/vapor/package.nix
@@ -1,4 +1,9 @@
-{ lib, fetchFromGitHub, stdenv, nix-update-script, }:
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+  nix-update-script,
+}:
 
 stdenv.mkDerivation rec {
   pname = "vapor";
@@ -16,13 +21,11 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
         runHook preInstall
-        
         # Install the package sources and manifest for Swift Package Manager integration
         mkdir -p $out/share/vapor
         cp -r Sources/ $out/share/vapor/
         cp Package.swift $out/share/vapor/
         cp -r README.md LICENSE $out/share/vapor/ 2>/dev/null || true
-        
         # Create a simple wrapper script for easy Swift Package Manager usage
         mkdir -p $out/bin
         cat > $out/bin/vapor-version << 'EOF'
@@ -33,7 +36,6 @@ stdenv.mkDerivation rec {
     echo '.package(path: "'$out'/share/vapor")'
     EOF
         chmod +x $out/bin/vapor-version
-        
         runHook postInstall
   '';
 
@@ -42,9 +44,9 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Server-side Swift HTTP web framework";
     longDescription = ''
-      Vapor is an HTTP web framework for Swift. It provides a beautifully 
-      expressive and easy-to-use foundation for your next website, API, or 
-      cloud project. Built with a non-blocking, event-driven architecture, 
+      Vapor is an HTTP web framework for Swift. It provides a beautifully
+      expressive and easy-to-use foundation for your next website, API, or
+      cloud project. Built with a non-blocking, event-driven architecture,
       Vapor allows you to build high-performant, scalable APIs and HTTP servers.
     '';
     homepage = "https://vapor.codes";
