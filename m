From: =?utf-8?q?Kry=C5=A1tof_Baksa?= <git@baksa.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.kde-material-you-colors: Install required plasmoid and patch the warning
Date: Wed, 28 Oct 2026 19:57:06 +0000
Message-ID: <580213.patch.a99cd0c5b416@nixpkgs.nixlore.dev>
In-Reply-To: <580213@nixpkgs.nixlore.dev>
References: <580213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580213/commits/a99cd0c5b41653556787b169f49068ffe485407c
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-material-you-colors/fix-warning.patch | 22 +++++++++++++++++++
 .../kd/kde-material-you-colors/package.nix    |  9 ++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/kd/kde-material-you-colors/fix-warning.patch

diff --git a/pkgs/by-name/kd/kde-material-you-colors/fix-warning.patch b/pkgs/by-name/kd/kde-material-you-colors/fix-warning.patch
new file mode 100644
index 000000000000..a598ac045749
--- /dev/null
+++ b/pkgs/by-name/kd/kde-material-you-colors/fix-warning.patch
@@ -0,0 +1,22 @@
+diff --git a/src/plasmoid/package/contents/ui/FullRepresentation.qml b/src/plasmoid/package/contents/ui/FullRepresentation.qml
+index 1b321c0..17e777e 100644
+--- a/src/plasmoid/package/contents/ui/FullRepresentation.qml
++++ b/src/plasmoid/package/contents/ui/FullRepresentation.qml
+@@ -29,7 +29,7 @@ ColumnLayout {
+ 
+     property string execName: 'kde-material-you-colors'
+     property string execPath: ""
+-    property string checkBackendCommand: 'ps -o user:256,pid,cmd -C ' + execName + ' --no-headers | grep -e "' + username + '" | grep -v "<defunct>" | grep -ve "--version" | awk \'{print $2}\''
++    property string checkBackendCommand: 'ps -o user:256,pid,cmd -C .kde-material-you-colors-wrapped --no-headers | grep -e "' + username + '" | grep -v "<defunct>" | grep -ve "--version" | awk \'{print $2}\''
+     property string startBackendCommand: execPath
+     property string autoStartBackendCommand: execPath + ' --autostart;' + execPath
+     property string backendVersionCommand: execPath + ' --version'
+@@ -644,7 +644,7 @@ ColumnLayout {
+                             type: Kirigami.MessageType.Error
+                             visible: !backendRunning
+ 
+-                            text: qsTr("Backend is not running. This Plasmoid requires <a href=\"https://github.com/luisbocanegra/kde-material-you-colors\">kde-material-you-colors</a> to be installed and running to work.")
++                            text: qsTr("Backend is not running.")
+ 
+                             onLinkActivated: link => Qt.openUrlExternally(link)
+ 
diff --git a/pkgs/by-name/kd/kde-material-you-colors/package.nix b/pkgs/by-name/kd/kde-material-you-colors/package.nix
index e92312593ea2..10d478e171a4 100644
--- a/pkgs/by-name/kd/kde-material-you-colors/package.nix
+++ b/pkgs/by-name/kd/kde-material-you-colors/package.nix
@@ -16,6 +16,10 @@ python3.pkgs.buildPythonPackage (finalAttrs: {
     hash = "sha256-sN7u3jePevJnTHhQL6eAYKU2AD2QNW7VYuEHLN5RsK8=";
   };
 
+  patches = [
+    ./fix-warning.patch
+  ];
+
   build-system = with python3.pkgs; [ setuptools ];
   dependencies = with python3.pkgs; [
     dbus-python
@@ -26,6 +30,11 @@ python3.pkgs.buildPythonPackage (finalAttrs: {
     pywal16
   ];
 
+  postInstall = ''
+    mkdir -p $out/share/plasma/plasmoids/luisbocanegra.kdematerialyou.colors
+    cp -r src/plasmoid/package/* $out/share/plasma/plasmoids/luisbocanegra.kdematerialyou.colors
+  '';
+
   pythonImportsCheck = [ "kde_material_you_colors" ];
 
   doCheck = false; # no unittests, and would require KDE desktop environment
