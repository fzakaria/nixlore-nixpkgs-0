From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] safeeyes: 2.2.3 -> 3.2.0
Date: Thu, 16 Oct 2025 20:56:31 +0000
Message-ID: <452727.patch.58e1a4a3839c@nixpkgs.nixlore.dev>
In-Reply-To: <452727@nixpkgs.nixlore.dev>
References: <452727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452727/commits/58e1a4a3839ca2fdc1c5365a2a2bfb2bb9450fd0
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/safeeyes/package.nix | 34 ++++++++++++++++------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sa/safeeyes/package.nix b/pkgs/by-name/sa/safeeyes/package.nix
index 8192162159f8..69e6d015ac24 100644
--- a/pkgs/by-name/sa/safeeyes/package.nix
+++ b/pkgs/by-name/sa/safeeyes/package.nix
@@ -6,35 +6,35 @@
   gobject-introspection,
   libnotify,
   wlrctl,
-  gtk3,
+  gtk4,
+  gettext,
   safeeyes,
   testers,
   xprintidle,
   xprop,
   wrapGAppsHook3,
+  versionCheckHook,
+  nix-update-script,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "safeeyes";
-  version = "2.2.3";
+  version = "3.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-VE+pcCSblj5CADJppyM1mUchOibUtr7NrVwINrSprY0=";
+    hash = "sha256-t8PMQxQjfyW3t0bamo8kAlminAMfUe0ThtzrgUc33Xo=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py --replace-fail "root_dir = sys.prefix" "root_dir = '/'"
-  '';
-
   nativeBuildInputs = [
     wrapGAppsHook3
     gobject-introspection
   ];
 
   buildInputs = [
-    gtk3
+    gtk4
+    gettext
     libnotify
   ];
 
@@ -46,17 +46,17 @@ python3.pkgs.buildPythonApplication rec {
     xlib
     pygobject3
     dbus-python
-    croniter
     packaging
   ];
 
+  optional-dependencies = with python3.pkgs; {
+    healthstats = [ croniter ];
+    wayland = [ pywayland ];
+  };
+
   # Prevent double wrapping, let the Python wrapper use the args in preFixup.
   dontWrapGApps = true;
 
-  postInstall = ''
-    mv $out/lib/python*/site-packages/share $out/share
-  '';
-
   preFixup = ''
     makeWrapperArgs+=(
       "''${gappsWrapperArgs[@]}"
@@ -75,7 +75,13 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonImportsCheck = [ "safeeyes" ];
 
-  passthru.tests.version = testers.testVersion { package = safeeyes; };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = safeeyes; };
+  };
 
   meta = {
     homepage = "http://slgobinath.github.io/SafeEyes";
