From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] glycin-loaders: Use source from libglycin
Date: Sun, 18 Jan 2026 17:57:22 +0000
Message-ID: <481377.patch.00725370ded3@nixpkgs.nixlore.dev>
In-Reply-To: <481377@nixpkgs.nixlore.dev>
References: <481377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481377/commits/00725370ded3ea5254784d5d4c8673ceb79e2cda
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These should be updated in lockstep.

Also remove update script – we will consider libglycin the main package.
---
 pkgs/by-name/gl/glycin-loaders/package.nix | 49 ++--------------------
 pkgs/by-name/li/libglycin/package.nix      |  5 +++
 2 files changed, 8 insertions(+), 46 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index 8f696d952faa..ee760ac707d6 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -1,12 +1,12 @@
 {
   stdenv,
   lib,
-  fetchurl,
   cairo,
   cargo,
   gettext,
-  gnome,
+  glib,
   gtk4,
+  libglycin,
   lcms2,
   libheif,
   libjxl,
@@ -18,25 +18,12 @@
   pkg-config,
   rustc,
   rustPlatform,
-  common-updater-scripts,
-  _experimental-update-script-combinators,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glycin-loaders";
-  version = "2.0.7";
 
-  src = fetchurl {
-    url = "mirror://gnome/sources/glycin/${lib.versions.majorMinor finalAttrs.version}/glycin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-xBasKbbT7NxnuQwVU3uhKTzrevlvoQHK5nt9HTflCrA=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
-    name = "glycin-loaders-deps-${finalAttrs.version}";
-    hash = "sha256-UVVVjMt4vWkLob0H/MxIaW6rkBSFImu+5dezaCnc3Q8=";
-    dontConfigure = true;
-  };
+  inherit (libglycin) version src cargoDeps;
 
   nativeBuildInputs = [
     cargo
@@ -76,36 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
 
-  passthru = {
-    updateScript =
-      let
-        updateSource = gnome.updateScript {
-          attrPath = "glycin-loaders";
-          packageName = "glycin";
-        };
-        updateLockfile = {
-          command = [
-            "sh"
-            "-c"
-            ''
-              PATH=${
-                lib.makeBinPath [
-                  common-updater-scripts
-                ]
-              }
-              update-source-version glycin-loaders --ignore-same-version --source-key=cargoDeps.vendorStaging > /dev/null
-            ''
-          ];
-          # Experimental feature: do not copy!
-          supportedFeatures = [ "silent" ];
-        };
-      in
-      _experimental-update-script-combinators.sequence [
-        updateSource
-        updateLockfile
-      ];
-  };
-
   meta = {
     description = "Glycin loaders for several formats";
     homepage = "https://gitlab.gnome.org/GNOME/glycin";
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index 68f3acadeacd..d9aa9c5bb467 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -13,6 +13,7 @@
   vala,
   gi-docgen,
   gobject-introspection,
+  glycin-loaders,
   libseccomp,
   lcms2,
   gtk4,
@@ -137,6 +138,10 @@ stdenv.mkDerivation (finalAttrs: {
             sponge = "${moreutils}/bin/sponge";
           }
         );
+
+    tests = {
+      inherit glycin-loaders;
+    };
   };
 
   meta = {
