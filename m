From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iozone: 3.507 -> 3.508
Date: Thu, 09 Oct 2025 13:43:26 +0000
Message-ID: <450291.patch.f5ea7cc4ffd2@nixpkgs.nixlore.dev>
In-Reply-To: <450291@nixpkgs.nixlore.dev>
References: <450291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450291/commits/f5ea7cc4ffd2ef7eb2734c5513d380380ff7fa68
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add versionCheck
---
 pkgs/by-name/io/iozone/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/io/iozone/package.nix b/pkgs/by-name/io/iozone/package.nix
index d807a43b9f09..ff0d4c1de319 100644
--- a/pkgs/by-name/io/iozone/package.nix
+++ b/pkgs/by-name/io/iozone/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   gnuplot,
+  versionCheckHook,
 }:
 
 let
@@ -21,11 +22,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "iozone";
-  version = "3.507";
+  version = "3.508";
 
   src = fetchurl {
     url = "http://www.iozone.org/src/current/iozone${lib.replaceStrings [ "." ] [ "_" ] version}.tar";
-    hash = "sha256-HoCHraBW9dgBjuC8dmhtQW/CJR7QMDgFXb0K940eXOM=";
+    hash = "sha256-7lWvMQpl7Jfh2yFK69de6H9Fi1Kc6j2jcIGmOXTorOM=";
   };
 
   license = fetchurl {
@@ -62,6 +63,10 @@ stdenv.mkDerivation rec {
       --replace gnu3d.dem $out/libexec/gnu3d.dem
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-v";
+  doInstallCheck = true;
+
   meta = {
     description = "Filesystem benchmark tool";
     homepage = "http://www.iozone.org/";
