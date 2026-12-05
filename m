From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.6.1 -> 2.6.3
Date: Sat, 05 Dec 2026 19:54:23 +0000
Message-ID: <598080.patch.b6250c934e5a@nixpkgs.nixlore.dev>
In-Reply-To: <598080@nixpkgs.nixlore.dev>
References: <598080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598080/commits/b6250c934e5a5da9f14a836d182ad07b8d1f6128
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Faugus/faugus-launcher/releases/tag/2.6.3
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 2f6576e0c76b..ec850ffe6538 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -4,10 +4,12 @@
   coreutils,
   gamemode,
   gawk,
+  glib-networking,
   gnugrep,
   gobject-introspection,
   gst_all_1,
   icoextract,
+  legendary-gl,
   libadwaita,
   libgudev,
   libmanette,
@@ -18,6 +20,7 @@
   pciutils,
   python3Packages,
   umu-launcher,
+  webkitgtk_6_0,
   wrapGAppsHook4,
   xdg-utils,
   lsfgSupport ? false,
@@ -26,13 +29,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.6.1";
+  version = "2.6.3";
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-1a43XJwGZ3BAdtVbtE3abNBMa3wttkBfUiSC1g3H+nk=";
+    hash = "sha256-HUuEpjq8r+4aZGqc0uHyssJKNldLBJLNr5/p749Tivg=";
   };
 
   postPatch = ''
@@ -40,7 +43,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "/usr/bin/python3" "${python3Packages.python.interpreter}"
 
     substituteInPlace faugus/path_manager.py \
-      --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'"
+      --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'" \
+      --replace-fail "PathManager.user_data('faugus-launcher/legendary')" "'${lib.getExe legendary-gl}'"
   ''
   + lib.optionalString lsfgSupport ''
     substituteInPlace faugus/path_manager.py \
@@ -55,9 +59,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   buildInputs = [
+    glib-networking
     libadwaita
     libmanette
     libgudev
+    webkitgtk_6_0
   ]
   ++ (with gst_all_1; [
     gst-plugins-base
