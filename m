From: "Moritz Hedtke" <Moritz.Hedtke@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] wip
Date: Sun, 28 Sep 2025 16:07:56 +0000
Message-ID: <446934.patch.0feb4e8ffb99@nixpkgs.nixlore.dev>
In-Reply-To: <446934@nixpkgs.nixlore.dev>
References: <446934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446934/commits/0feb4e8ffb99d85a1927d265ed1023fdf7df1043
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dogtail/default.nix        | 48 ++++++++++++++-----
 1 file changed, 35 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index e3e5fd963dd3..19537e36b3c7 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -56,6 +56,41 @@ buildPythonPackage rec {
     gsettings-desktop-schemas
   ];
 
+  checkPhase = ''
+    runHook preCheck
+    export HOME=$(mktemp -d)
+    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:$XDG_DATA_DIRS
+    gsettings set org.gnome.desktop.interface toolkit-accessibility true
+    echo "<busconfig>
+      <type>session</type>
+      <listen>unix:tmpdir=$TMPDIR</listen>
+      <listen>unix:path=/build/system_bus_socket</listen>
+      <standard_session_servicedirs/>
+      <policy context=\"default\">
+        <!-- Allow everything to be sent -->
+        <allow send_destination=\"*\" eavesdrop=\"true\"/>
+        <!-- Allow everything to be received -->
+        <allow eavesdrop=\"true\"/>
+        <!-- Allow anyone to own anything -->
+        <allow own=\"*\"/>
+      </policy>
+    </busconfig>" > dbus.cfg
+
+    export PATH=${
+        lib.makeBinPath (
+          [
+            dbus
+          ]
+        )
+    }:$PATH
+    export USER="$(id -u -n)"
+    export DBUS_SYSTEM_BUS_ADDRESS=unix:path=/build/system_bus_socket
+    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+       --config-file dbus.cfg \
+      ${python.interpreter} -c 'from dogtail.tree import root, Node'
+    runHook postCheck
+  '';
+
   dontWrapGApps = true;
 
   preFixup = ''
@@ -64,19 +99,6 @@ buildPythonPackage rec {
 
   doCheck = true;
 
-  XDG_DATA_DIRS = "${gsettings-desktop-schemas}/share/gsettings-schemas/gsettings-desktop-schemas-48.0/";
-
-  installCheckPhase = ''
-    export HOME=$(mktemp -d)
-    ${glib.bin}/bin/gsettings set org.gnome.desktop.interface toolkit-accessibility true
-  '';
-
-  #checkPhase = ''
-  #  python -c 'from dogtail.tree import root, Node'
-  #'';
-
-  pythonImportsCheck = [ "dogtail.tree" ];
-
   meta = {
     description = "GUI test tool and automation framework that uses Accessibility technologies to communicate with desktop applications";
     homepage = "https://gitlab.com/dogtail/dogtail";
