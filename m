From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] resources: 1.10.2 -> 51
Date: Mon, 21 Sep 2026 03:04:45 +0000
Message-ID: <565399.patch.62973f84027d@nixpkgs.nixlore.dev>
In-Reply-To: <565399@nixpkgs.nixlore.dev>
References: <565399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565399/commits/62973f84027dfe0a41c306db1e20662419a6a7e3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 061813a9b53749f001e0c12847d7c71b5bd71184)
---
 pkgs/by-name/re/resources/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
index 4946f8f1e76e..1ed6c88a175c 100644
--- a/pkgs/by-name/re/resources/package.nix
+++ b/pkgs/by-name/re/resources/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchFromGitLab,
   appstream-glib,
   autoAddDriverRunpath,
   cargo,
@@ -18,23 +18,25 @@
   dmidecode,
   util-linux,
   systemd,
+  libsoup_3,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "resources";
-  version = "1.10.2";
+  version = "51.0";
 
-  src = fetchFromGitHub {
-    owner = "nokyan";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "GNOME/Incubator";
     repo = "resources";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-BkyWq3Cwt34lNQ/p1iQcfIlkCefE2YeiQMd1T6ODbxw=";
+    tag = finalAttrs.version;
+    hash = "sha256-ZdLBWawoD07SxC+/QTeyOXx7uAyazP6XjLeTF6lsWRw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-zzSqwc+MoYoieOT0qmgfxKG8/HLGTVsTgcru5wZgn2M=";
+    hash = "sha256-m4LwmA5mwd2bUK5X26HJvIr6hxf75O+9WGEfYVthSh0=";
   };
 
   nativeBuildInputs = [
@@ -54,6 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk4
     libadwaita
+    libsoup_3
   ];
 
   # Check all Command::new
@@ -63,10 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
     systemd # udevadm
   ];
 
-  mesonFlags = [
-    (lib.mesonOption "profile" "default")
-  ];
-
   preFixup = ''
     gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps})
   '';
@@ -76,9 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   meta = {
-    changelog = "https://github.com/nokyan/resources/releases/tag/v${finalAttrs.version}";
     description = "Monitor your system resources and processes";
-    homepage = "https://github.com/nokyan/resources";
+    homepage = "https://gitlab.gnome.org/GNOME/Incubator/resources";
     license = lib.licenses.gpl3Plus;
     mainProgram = "resources";
     maintainers = with lib.maintainers; [
