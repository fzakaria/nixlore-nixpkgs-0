From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cage: 0.2.1 -> 0.3.0
Date: Fri, 24 Apr 2026 19:39:10 +0000
Message-ID: <513156.patch.adc71aa1a270@nixpkgs.nixlore.dev>
In-Reply-To: <513156@nixpkgs.nixlore.dev>
References: <513156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513156/commits/adc71aa1a270fc5f362a60f4d7d80838bd44ca10
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove previously applied patches as it's now upstream in 0.3.0
---
 pkgs/by-name/ca/cage/package.nix | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ca/cage/package.nix b/pkgs/by-name/ca/cage/package.nix
index 7326ee2dc221..d787ee6dbb18 100644
--- a/pkgs/by-name/ca/cage/package.nix
+++ b/pkgs/by-name/ca/cage/package.nix
@@ -2,14 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
   wayland-scanner,
   scdoc,
   makeWrapper,
-  wlroots_0_19,
+  wlroots_0_20,
   wayland,
   wayland-protocols,
   pixman,
@@ -23,25 +22,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cage";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "cage-kiosk";
     repo = "cage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-P9MhIl2YIE2hwT5Yr0Cpes5S12evb0aj9oOPLeehkw0=";
+    hash = "sha256-NLoz11bfeZwesmwLmyytuB6/vSwIsnDWKzyAXFe+YZ0=";
   };
 
-  patches = [
-    # backport of https://github.com/cage-kiosk/cage/pull/461
-    # to fix https://github.com/cage-kiosk/cage/issues/456
-    # remove on next release
-    (fetchpatch {
-      url = "https://github.com/cage-kiosk/cage/commit/832e88b0c964a324bb09c7af02ed0650b73dfb9b.patch";
-      hash = "sha256-8dyJL46xXGkw3pF9uskX8H72s0hUO1BhU2UMaoEwz4U=";
-    })
-  ];
-
   depsBuildBuild = [
     pkg-config
   ];
@@ -56,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    wlroots_0_19
+    wlroots_0_20
     wayland
     wayland-protocols
     pixman
@@ -66,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
   ];
 
-  postFixup = lib.optionalString wlroots_0_19.enableXWayland ''
+  postFixup = lib.optionalString wlroots_0_20.enableXWayland ''
     wrapProgram $out/bin/cage --prefix PATH : "${xwayland}/bin"
   '';
 
