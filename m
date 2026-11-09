From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musicus: 0.1.0 -> 0.2.0
Date: Mon, 09 Nov 2026 17:16:33 +0000
Message-ID: <585587.patch.3a81056e5f42@nixpkgs.nixlore.dev>
In-Reply-To: <585587@nixpkgs.nixlore.dev>
References: <585587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585587/commits/3a81056e5f42944f31cd4524b0c84cc4ff212222
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musicus/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/musicus/package.nix b/pkgs/by-name/mu/musicus/package.nix
index fda320de1a16..ab3f48366fe6 100644
--- a/pkgs/by-name/mu/musicus/package.nix
+++ b/pkgs/by-name/mu/musicus/package.nix
@@ -5,12 +5,14 @@
   meson,
   ninja,
   blueprint-compiler,
+  cmake,
   wrapGAppsHook4,
   desktop-file-utils,
   rustPlatform,
   cargo,
   rustc,
   pkg-config,
+  aws-lc,
   glib,
   libadwaita,
   sqlite,
@@ -22,24 +24,25 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "musicus";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "johrpan";
     repo = "musicus";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6+JcgseNgHN7q6v0+gcDmZKA7wr52QVG1lncxNynORU=";
+    hash = "sha256-dRioyeyfCZJVZIJUEGlO7AK+s1Ry+JPcIrMNOe+C4V0=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-PWqt5G+OjijyAoSj61iUjWBT6bV5d54okF/vm0+hWsA=";
+    hash = "sha256-asrwC9G3pxH7Fw58e+hj0GJcLSL+hWnFid2fiBimNc8=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     blueprint-compiler
+    cmake
     wrapGAppsHook4
     rustPlatform.cargoSetupHook
     cargo
@@ -49,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     glib
     libadwaita
     dbus
