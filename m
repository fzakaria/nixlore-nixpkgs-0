From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] wxwidgets-prusa3d: fix to nixpkgs standards
Date: Sun, 01 Nov 2026 15:21:30 +0000
Message-ID: <581801.patch.d93bde8c5278@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/d93bde8c527824c77da3dc81bf29aa10829740d4
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct version to 3.1.4-unstable-2022-02-11, since this package is
built from a branch with a version number in it, rather than a tag, so
cannot be considered a stable release.

Set structuredAttrs and strictDeps to match requirements for new
packages.

Update the pname to match the upstream package name.

Update metadata to reflect the state of this package and to use license
operators rather than an unqualified list of licenses/exceptions.
---
 pkgs/by-name/wx/wxwidgets-prusa3d/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wx/wxwidgets-prusa3d/package.nix b/pkgs/by-name/wx/wxwidgets-prusa3d/package.nix
index 60cbc4a21370..5ed673602f88 100644
--- a/pkgs/by-name/wx/wxwidgets-prusa3d/package.nix
+++ b/pkgs/by-name/wx/wxwidgets-prusa3d/package.nix
@@ -16,8 +16,11 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "wxwidgets-prusa3d-patched";
-  version = "3.1.4";
+  pname = "wxwidgets";
+  version = "3.1.4-unstable-2022-02-11";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "prusa3d";
@@ -91,8 +94,8 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
-    homepage = "https://www.wxwidgets.org/";
-    description = "Cross-Platform C++ GUI Library";
+    homepage = "https://github.com/prusa3d/wxWidgets";
+    description = "Cross-Platform C++ GUI Library with Prusa patches";
     longDescription = ''
       wxWidgets gives you a single, easy-to-use API for writing GUI applications
       on multiple platforms that still utilize the native platform's controls
@@ -102,11 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
       online help, network programming, streams, clipboard and drag and drop,
       multithreading, image loading and saving in a variety of popular formats,
       database support, HTML viewing and printing, and much more.
+
+      This package includes patches made by Prusa to support Prusa Slicer.
     '';
-    license = with lib.licenses; [
-      lgpl2Plus
-      wxWindowsException31
-    ];
+    license = with lib.licenses; WITH lgpl2Plus wxWindowsException31;
     platforms = lib.platforms.unix;
   };
 })
