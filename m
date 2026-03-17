From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnumeric: fix build for unkown bool error
Date: Tue, 17 Mar 2026 03:23:23 +0000
Message-ID: <500614.patch.52980ff9ec9c@nixpkgs.nixlore.dev>
In-Reply-To: <500614@nixpkgs.nixlore.dev>
References: <500614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500614/commits/52980ff9ec9c005732e0532c1880d221b6eb5fd2
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnumeric/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gn/gnumeric/package.nix b/pkgs/by-name/gn/gnumeric/package.nix
index e83fa1a42754..c970c80a1bf2 100644
--- a/pkgs/by-name/gn/gnumeric/package.nix
+++ b/pkgs/by-name/gn/gnumeric/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchpatch,
   pkg-config,
   intltool,
   libxml2,
@@ -37,6 +37,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fv4RlIfJiLY3MbsAsgRgJ010/Ob1X1be29XfoweCMpI=";
   };
 
+  patches = [
+    # Replace bool type with gboolean.
+    # See https://gitlab.gnome.org/GNOME/gnumeric/-/merge_requests/39.
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/gnumeric/-/commit/dee6523426b75c10c36b188fafe6e7a27b6631e3.patch";
+      hash = "sha256-a4KgxsrU9m/dZqu2LNC+jWiXvCTcRPzZW/67pg8yLGY=";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail 'GLIB_COMPILE_RESOURCES=' 'GLIB_COMPILE_RESOURCES="glib-compile-resources"#'
+  '';
+
   preConfigure = ''
     ./autogen.sh
   '';
@@ -74,11 +88,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  postPatch = ''
-    substituteInPlace configure.ac \
-      --replace-fail 'GLIB_COMPILE_RESOURCES=' 'GLIB_COMPILE_RESOURCES="glib-compile-resources"#'
-  '';
-
   passthru = {
     updateScript = gnome.updateScript {
       packageName = "gnumeric";
