From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fwbuilder: refactor package definitions and meta
Date: Tue, 22 Jul 2025 15:56:03 +0000
Message-ID: <427489.patch.a37099dfd3a6@nixpkgs.nixlore.dev>
In-Reply-To: <427489@nixpkgs.nixlore.dev>
References: <427489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427489/commits/a37099dfd3a6ab516dd0412d2eff5ea098228288
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwbuilder: fix maintainers
---
 pkgs/by-name/fw/fwbuilder/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/fw/fwbuilder/package.nix b/pkgs/by-name/fw/fwbuilder/package.nix
index 284e302f0188..df127b579422 100644
--- a/pkgs/by-name/fw/fwbuilder/package.nix
+++ b/pkgs/by-name/fw/fwbuilder/package.nix
@@ -4,20 +4,19 @@
   fetchFromGitHub,
   cmake,
   ninja,
-  wrapQtAppsHook,
   wayland,
   wayland-protocols,
-  qtwayland,
+  libsForQt5,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fwbuilder";
   version = "6.0.0-rc1";
 
   src = fetchFromGitHub {
     owner = "fwbuilder";
     repo = "fwbuilder";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-j5HjGcIqq93Ca9OBqEgSotoSXyw+q6Fqxa3hKk1ctwQ=";
   };
 
@@ -31,16 +30,16 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     ninja
-    wrapQtAppsHook
+    libsForQt5.wrapQtAppsHook
   ];
 
   buildInputs = [
     wayland
     wayland-protocols
-    qtwayland
+    libsForQt5.qtwayland
   ];
 
-  meta = with lib; {
+  meta = {
     description = "GUI Firewall Management Application";
     longDescription = ''
       Firewall Builder is a GUI firewall management application for iptables,
@@ -49,8 +48,8 @@ stdenv.mkDerivation rec {
       managed from a single UI.
     '';
     homepage = "https://github.com/fwbuilder/fwbuilder";
-    license = licenses.gpl2Only;
-    platforms = platforms.linux;
-    maintainers = [ maintainers.elatov ];
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ elatov ];
   };
-}
+})
