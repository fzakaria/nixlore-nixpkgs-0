From: =?utf-8?q?Philippe_H=C3=BCrlimann?= <p@hurlimann.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodi: set src using applyPatches
Date: Wed, 11 Nov 2026 11:37:30 +0000
Message-ID: <586680.patch.4bc8b9f46656@nixpkgs.nixlore.dev>
In-Reply-To: <586680@nixpkgs.nixlore.dev>
References: <586680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586680/commits/4bc8b9f46656d7a781e6d8b3f308c2d3df45e5ae
X-GitHub-Login: p-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows everything that inherits src from kodi to build from the
patched source e.g. the texturePacker when kodi is being cross-compiled.
---
 pkgs/applications/video/kodi/unwrapped.nix | 55 ++++++++++++----------
 1 file changed, 29 insertions(+), 26 deletions(-)

diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index c669317bceaf..f338a5860331 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   fetchzip,
+  applyPatches,
   autoconf,
   automake,
   libtool,
@@ -247,34 +248,36 @@ stdenv.mkDerivation (
     version = "21.3";
     kodiReleaseName = "Omega";
 
-    src = fetchFromGitHub {
-      owner = "xbmc";
-      repo = "xbmc";
-      rev = "${finalAttrs.version}-${finalAttrs.kodiReleaseName}";
-      hash = "sha256-36wBAqGEDCRZ4t1ygTg03Pyk7Gg9quUTUGD3SBp6nCk=";
+    src = applyPatches {
+      src = fetchFromGitHub {
+        owner = "xbmc";
+        repo = "xbmc";
+        rev = "${finalAttrs.version}-${finalAttrs.kodiReleaseName}";
+        hash = "sha256-36wBAqGEDCRZ4t1ygTg03Pyk7Gg9quUTUGD3SBp6nCk=";
+      };
+
+      patches = [
+        # TexturePacker has some conditionals on GIFLIB 5, which break with
+        # GIFLIB 6. This has been extended to support all versions >= 5 upstream,
+        # but has not yet made it into a release.
+        # https://github.com/xbmc/xbmc/pull/28016
+        (fetchpatch {
+          name = "texturepacker-giflib-6.patch";
+          url = "https://github.com/xbmc/xbmc/commit/29492cbd20d4c90a9c00a30ab525d4d0e81a968b.patch";
+          hash = "sha256-WNaODPCtRfn30jVU5HbBnAO2Vl/MQp2CYmKOTTyDGZI=";
+        })
+
+        # Upstream only support pcre-cpp which is deprecated and to be removed
+        # from nixpkgs. This patch moves all usages to pcre2
+        # See https://github.com/xbmc/xbmc/issues/23184
+        (fetchpatch {
+          name = "kodi-21.3-pcre2.patch";
+          url = "https://gitlab.archlinux.org/archlinux/packaging/packages/kodi/-/raw/9fdc116256e7c610e2045d5bc6fb3c234234a88d/kodi-21.3-pcre2.patch";
+          hash = "sha256-PJXfuZl8f4WfTjtL5CFMDEQuB40tlTWu7LvkBUeX5DE=";
+        })
+      ];
     };
 
-    patches = [
-      # TexturePacker has some conditionals on GIFLIB 5, which break with
-      # GIFLIB 6. This has been extended to support all versions >= 5 upstream,
-      # but has not yet made it into a release.
-      # https://github.com/xbmc/xbmc/pull/28016
-      (fetchpatch {
-        name = "texturepacker-giflib-6.patch";
-        url = "https://github.com/xbmc/xbmc/commit/29492cbd20d4c90a9c00a30ab525d4d0e81a968b.patch";
-        hash = "sha256-WNaODPCtRfn30jVU5HbBnAO2Vl/MQp2CYmKOTTyDGZI=";
-      })
-
-      # Upstream only support pcre-cpp which is deprecated and to be removed
-      # from nixpkgs. This patch moves all usages to pcre2
-      # See https://github.com/xbmc/xbmc/issues/23184
-      (fetchpatch {
-        name = "kodi-21.3-pcre2.patch";
-        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/kodi/-/raw/9fdc116256e7c610e2045d5bc6fb3c234234a88d/kodi-21.3-pcre2.patch";
-        hash = "sha256-PJXfuZl8f4WfTjtL5CFMDEQuB40tlTWu7LvkBUeX5DE=";
-      })
-    ];
-
     # make  derivations declared in the let binding available here, so
     # they can be overridden
     inherit
