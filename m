From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] budgie-desktop: 10.10.1 -> 10.10.2
Date: Sun, 08 Mar 2026 06:05:28 +0000
Message-ID: <497820.patch.018789d09ff6@nixpkgs.nixlore.dev>
In-Reply-To: <497820@nixpkgs.nixlore.dev>
References: <497820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497820/commits/018789d09ff6a1b817b679fd715c9da244160f51
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/budgie-desktop/compare/v10.10.1...v10.10.2
---
 pkgs/by-name/bu/budgie-desktop/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-desktop/package.nix b/pkgs/by-name/bu/budgie-desktop/package.nix
index 34b2115852a7..d7467b3da17b 100644
--- a/pkgs/by-name/bu/budgie-desktop/package.nix
+++ b/pkgs/by-name/bu/budgie-desktop/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   accountsservice,
   alsa-lib,
   budgie-desktop-services,
@@ -39,11 +38,13 @@
   vala,
   validatePkgConfig,
   wrapGAppsHook3,
+  xdg-desktop-portal,
 }:
 
 let
   pythonEnv = python3.withPackages (
     pp: with pp; [
+      dbus-python
       psutil
       pygobject3
       systemd-python
@@ -52,14 +53,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-desktop";
-  version = "10.10.1";
+  version = "10.10.2";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-6SRnub0FMRE9AcHwsnYH4WMdG2kqEpl5dfHy56FwrGU=";
+    hash = "sha256-Eaq7/LY65HpyPRfR57FWDPqkVqBbymlHHQHFUvxER20=";
   };
 
   outputs = [
@@ -70,13 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./plugins.patch
-
-    # Don't use scaling factors
-    # https://github.com/BuddiesOfBudgie/budgie-desktop/pull/864
-    (fetchpatch {
-      url = "https://github.com/BuddiesOfBudgie/budgie-desktop/commit/03d18336c3d50d14e3e81ef03ef8ebd548d8e00c.patch";
-      hash = "sha256-pO1t3nnyYX2XDqH6wr+00MHsM0fAT0MOSuk+lN+2CNY=";
-    })
   ];
 
   nativeBuildInputs = [
@@ -130,6 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace src/session/budgie-desktop.in \
       --replace-fail "@bindir@/org.buddiesofbudgie.Services" "${lib.getExe budgie-desktop-services}" \
+      --replace-fail "@libexecdirroot@/xdg-desktop-portal" "${xdg-desktop-portal}/libexec/xdg-desktop-portal" \
       --replace-fail "@gsd_libexecdir@/budgie-session-compositor-ready" "${budgie-session}/libexec/budgie-session-compositor-ready"
 
     chmod +x src/bridges/labwc/labwc_bridge.py
