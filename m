From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] treewide: cleanup guards for doCheckByDefault and structuredAttrsByDefault
Date: Tue, 11 Aug 2026 14:15:58 +0000
Message-ID: <551506.patch.9f49ab4ceaa6@nixpkgs.nixlore.dev>
In-Reply-To: <551506@nixpkgs.nixlore.dev>
References: <551506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551506/commits/9f49ab4ceaa6b343543fc928f359b52034fd92e0
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are already false
---
 pkgs/by-name/gl/glib/package.nix        | 2 +-
 pkgs/by-name/lr/lrdf/package.nix        | 2 +-
 pkgs/stdenv/generic/make-derivation.nix | 9 ++++++---
 3 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index dc943d5d04a2..2539575e172c 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -313,7 +313,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   # Conditional necessary to break infinite recursion with passthru.tests
-  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck or config.doCheckByDefault or false ''
+  preCheck = lib.optionalString finalAttrs.finalPackage.doCheck or config.doCheckByDefault ''
     export LD_LIBRARY_PATH="$NIX_BUILD_TOP/glib-${finalAttrs.version}/glib/.libs''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH"
     export TZDIR="${tzdata}/share/zoneinfo"
     export XDG_CACHE_HOME="$TMP"
diff --git a/pkgs/by-name/lr/lrdf/package.nix b/pkgs/by-name/lr/lrdf/package.nix
index e166f11c84a9..40d64d0c1637 100644
--- a/pkgs/by-name/lr/lrdf/package.nix
+++ b/pkgs/by-name/lr/lrdf/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   autoreconfHook,
   librdf_raptor2,
-  doCheck ? config.doCheckByDefault or false,
+  doCheck ? config.doCheckByDefault,
   ladspaPlugins,
 }:
 
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 94b64173c583..a6db5a128520 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -185,9 +185,12 @@ let
 in
 config:
 let
-  doCheckByDefault = config.doCheckByDefault or false;
-  structuredAttrsByDefault = config.structuredAttrsByDefault or false;
-  inherit (config) enableParallelBuildingByDefault contentAddressedByDefault;
+  inherit (config)
+    enableParallelBuildingByDefault
+    contentAddressedByDefault
+    doCheckByDefault
+    structuredAttrsByDefault
+    ;
   userHook = config.stdenv.userHook or null;
   checkMeta = import ./check-meta.nix {
     inherit lib config;
