From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] timezonemap: Backport libsoup3 patch
Date: Thu, 24 Jul 2025 13:04:38 +0000
Message-ID: <428043.patch.17190b0493fe@nixpkgs.nixlore.dev>
In-Reply-To: <428043@nixpkgs.nixlore.dev>
References: <428043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428043/commits/17190b0493fe46c21af40b1232e68d2f74e2e6db
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the updated version from
https://salsa.debian.org/cinnamon-team/libtimezonemap/-/commit/ed57d8331a7429487b9c8ea97cc7bd684ed5a2e1
---
 pkgs/by-name/ti/timezonemap/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ti/timezonemap/package.nix b/pkgs/by-name/ti/timezonemap/package.nix
index ee22fb26d8fb..f8dc8af47ea4 100644
--- a/pkgs/by-name/ti/timezonemap/package.nix
+++ b/pkgs/by-name/ti/timezonemap/package.nix
@@ -10,7 +10,7 @@
   file,
   gobject-introspection,
   json-glib,
-  libsoup_2_4,
+  libsoup_3,
 }:
 
 stdenv.mkDerivation {
@@ -30,6 +30,13 @@ stdenv.mkDerivation {
       url = "https://git.launchpad.net/ubuntu/+source/libtimezonemap/plain/debian/patches/timezone-map-Never-try-to-access-to-free-d-or-null-values.patch?id=88f72f724e63df061204f6818c9a1e7d8c003e29";
       sha256 = "sha256-M5eR0uaqpJOeW2Ya1Al+3ZciXukzHpnjJTMVvdO0dPE=";
     })
+
+    # Port to libsoup3
+    # https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1068679
+    (fetchpatch {
+      url = "https://git.launchpad.net/ubuntu/+source/libtimezonemap/plain/debian/patches/port-to-libsoup3.patch?id=b8346a99d4abece742bce73780ccf0edfa0b99f0";
+      hash = "sha256-BHLVA3Vcakl9COAiSPo0OyFOUz4ejsxB22gJW/+m7NI=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -42,7 +49,7 @@ stdenv.mkDerivation {
     gtk3
     glib
     json-glib
-    libsoup_2_4
+    libsoup_3
   ];
 
   configureFlags = [
