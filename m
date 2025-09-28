From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/26] making progress
Date: Sun, 28 Sep 2025 16:07:54 +0000
Message-ID: <446934.patch.7a34ab4ae9ef@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/7a34ab4ae9ef31d7027eb4efdea01dd95a932eba
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dogtail/default.nix           | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index 5f1fc3fbd024..b74171fdefb7 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -15,6 +15,7 @@
   wrapGAppsHook3,
   fetchPypi,
   gnome-ponytail-daemon,
+  glib
 }:
 
 buildPythonPackage rec {
@@ -37,6 +38,12 @@ buildPythonPackage rec {
     dbus
     xvfb-run
     wrapGAppsHook3
+    gsettings-desktop-schemas
+    glib
+  ];
+
+  buildInputs = [
+    gsettings-desktop-schemas
   ];
 
   propagatedBuildInputs = [
@@ -46,6 +53,7 @@ buildPythonPackage rec {
     pyatspi
     pycairo
     gnome-ponytail-daemon
+    gsettings-desktop-schemas
   ];
 
   dontWrapGApps = true;
@@ -54,7 +62,13 @@ buildPythonPackage rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  #doCheck = true;
+  doCheck = true;
+
+  installCheckPhase = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  XDG_DATA_DIRS = "${gsettings-desktop-schemas}/share/gsettings-schemas/gsettings-desktop-schemas-48.0/";
 
   #checkPhase = ''
   #  python -c 'from dogtail.tree import root, Node'
