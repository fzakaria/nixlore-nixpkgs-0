From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/93] obs-studio-plugins.obs-composite-blur: 1.5.2 -> 1.6.1
Date: Thu, 26 Nov 2026 10:36:51 +0000
Message-ID: <593545.patch.83a5fa2dd4b5@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/83a5fa2dd4b518f837e8b09e969dbeaaaa710bfd
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../obs-studio/plugins/obs-composite-blur.nix | 22 ++-----------------
 1 file changed, 2 insertions(+), 20 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
index 92589a567ae8..7811feaba857 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-composite-blur.nix
@@ -2,14 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   obs-studio,
   cmake,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "obs-composite-blur";
-  version = "1.5.2";
+  version = "1.6.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,19 +17,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "FiniteSingularity";
     repo = "obs-composite-blur";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wT49bCxik8mrg+YleNelOPQQzqcYQR7ZSnzvPXA5D3g=";
+    hash = "sha256-HV3oEVpEwQqbx7xyExJEY14hgqnWjwQvg4Zy11RNFF0=";
   };
 
-  patches = [
-    # Fix build with glibc >= 2.43 (C23 const-preserving strrchr):
-    # https://github.com/FiniteSingularity/obs-composite-blur/pull/138
-    (fetchpatch {
-      name = "fix-strrchr-discarded-qualifiers.patch";
-      url = "https://github.com/FiniteSingularity/obs-composite-blur/commit/4773875d2ac1335f752b31ca4fb16229bff1a4aa.patch";
-      hash = "sha256-V9Mt48a4dALX3t4nXz45tNtKrlEgznjdyPeXYPMpGno=";
-    })
-  ];
-
   buildInputs = [
     obs-studio
   ];
@@ -39,13 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
   ];
 
-  postInstall = ''
-    rm -rf "$out/share"
-    mkdir -p "$out/share/obs"
-    mv "$out/data/obs-plugins" "$out/share/obs"
-    rm -rf "$out/obs-plugins" "$out/data"
-  '';
-
   meta = {
     description = "Comprehensive blur plugin for OBS that provides several different blur algorithms, and proper compositing";
     homepage = "https://github.com/FiniteSingularity/obs-composite-blur";
