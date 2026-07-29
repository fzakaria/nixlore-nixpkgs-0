From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] casilda: 1.2.2 -> 1.6.0
Date: Wed, 29 Jul 2026 10:11:13 +0000
Message-ID: <547042.patch.54e90df6098a@nixpkgs.nixlore.dev>
In-Reply-To: <547042@nixpkgs.nixlore.dev>
References: <547042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547042/commits/54e90df6098a88873ac26330b3d1d150b824ea2f
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casilda/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/casilda/package.nix b/pkgs/by-name/ca/casilda/package.nix
index ecc82d21079f..0e65836d649f 100644
--- a/pkgs/by-name/ca/casilda/package.nix
+++ b/pkgs/by-name/ca/casilda/package.nix
@@ -9,16 +9,18 @@
   glib,
   gtk4,
   wayland-protocols,
-  libepoxy,
   wayland,
   wayland-scanner,
   wlroots_0_20,
   libxkbcommon,
+  libdrm,
+  pixman,
+  linuxHeaders,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "casilda";
-  version = "1.2.2";
+  version = "1.6.0";
 
   outputs = [
     "out"
@@ -30,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jpu";
     repo = "casilda";
     tag = finalAttrs.version;
-    hash = "sha256-JMDS+fx0vUZnfNz5bzmTy8/4BkgMypWBp+qjorTVmK4=";
+    hash = "sha256-1Iq0RKte56gg69MRlEhfu5aWc+Vl7HgopS7RGIrf59w=";
   };
 
   depsBuildBuild = [ pkg-config ];
@@ -44,14 +46,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libepoxy
     glib
     wayland-protocols
     wayland # for wayland-server
     libxkbcommon
+    libdrm
+    pixman
     wlroots_0_20
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-I${linuxHeaders}/include/drm";
+
   propagatedBuildInputs = [ gtk4 ];
 
   strictDeps = true;
