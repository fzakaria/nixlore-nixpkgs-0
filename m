From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_10/26]_was_f=C3=BCr_ne_kacke?=
Date: Sun, 28 Sep 2025 16:07:59 +0000
Message-ID: <446934.patch.822e01d9ca2e@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/822e01d9ca2e046e6159cbef9cad61b5bffe06c5
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dogtail/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index 9004af805de9..e747ae8aa262 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -12,7 +12,7 @@
   fetchurl,
   dbus,
   xvfb-run,
-  wrapGAppsHook,
+  wrapGAppsHook3,
   fetchPypi,
   gnome-ponytail-daemon,
   glib,
@@ -36,7 +36,7 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     gobject-introspection
-    wrapGAppsHook
+    wrapGAppsHook3
     setuptools
   ];
 
@@ -51,11 +51,7 @@ buildPythonPackage rec {
 
   strictDeps = false; # broken with gobject-introspection setup hook https://github.com/NixOS/nixpkgs/issues/56943
   doCheck = false; # why?
-  dontWrapGApps = true; # prevent double wrapping
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}") # prevent double wrapping
-  '';
+  
 
   meta = {
     description = "GUI test tool and automation framework that uses Accessibility technologies to communicate with desktop applications";
