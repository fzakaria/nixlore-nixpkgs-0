From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] python3Packages.pyqt5: drop withWebKit flag
Date: Sun, 26 Apr 2026 19:19:50 +0000
Message-ID: <513769.patch.4ca9c70c29d6@nixpkgs.nixlore.dev>
In-Reply-To: <513769@nixpkgs.nixlore.dev>
References: <513769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513769/commits/4ca9c70c29d647ff451529d135b5112088f4513e
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqt/5.x.nix | 5 -----
 pkgs/top-level/python-aliases.nix            | 3 ++-
 pkgs/top-level/python-packages.nix           | 5 -----
 3 files changed, 2 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
index 66138c7cb5a1..85cedbede6af 100644
--- a/pkgs/development/python-modules/pyqt/5.x.nix
+++ b/pkgs/development/python-modules/pyqt/5.x.nix
@@ -17,7 +17,6 @@
   enableVerbose ? true,
   withConnectivity ? false,
   withMultimedia ? false,
-  withWebKit ? false,
   withWebSockets ? false,
   withLocation ? false,
   withSerialPort ? false,
@@ -139,7 +138,6 @@ buildPythonPackage rec {
     ]
     ++ lib.optional withConnectivity qtconnectivity
     ++ lib.optional withMultimedia qtmultimedia
-    ++ lib.optional withWebKit qtwebkit
     ++ lib.optional withWebSockets qtwebsockets
     ++ lib.optional withLocation qtlocation
     ++ lib.optional withSerialPort qtserialport
@@ -156,7 +154,6 @@ buildPythonPackage rec {
       pyqt-builder
     ]
     ++ lib.optional withConnectivity qtconnectivity
-    ++ lib.optional withWebKit qtwebkit
     ++ lib.optional withWebSockets qtwebsockets
     ++ lib.optional withLocation qtlocation
     ++ lib.optional withSerialPort qtserialport
@@ -170,7 +167,6 @@ buildPythonPackage rec {
   passthru = {
     inherit sip pyqt5-sip;
     multimediaEnabled = withMultimedia;
-    webKitEnabled = withWebKit;
     WebSocketsEnabled = withWebSockets;
     connectivityEnabled = withConnectivity;
     locationEnabled = withLocation;
@@ -191,7 +187,6 @@ buildPythonPackage rec {
     "PyQt5.QtGui"
   ]
   ++ lib.optional withWebSockets "PyQt5.QtWebSockets"
-  ++ lib.optional withWebKit "PyQt5.QtWebKit"
   ++ lib.optional withMultimedia "PyQt5.QtMultimedia"
   ++ lib.optional withConnectivity "PyQt5.QtBluetooth"
   ++ lib.optional withLocation "PyQt5.QtPositioning"
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 51ad92ac4720..6c41a0978fd5 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -432,9 +432,10 @@ mapAliases {
   pypcap = throw "pypcap has been removed because it is broken and unmaintained upstream."; # added 2025-06-18
   pyqldb = throw "pyqldb has been removed, because the underlying service is reaching end of support"; # added 2025-07-30
   pyqt5-stubs = throw "'pyqt5-stubs' has been removed as it was unused and depended on vulnerable qt5 webengine"; # Added 2026-01-15
+  pyqt5-webkit = throw "'pyqt5-webkit' has been removed as it depended on insecure&unmaintained qtwebkit"; # Added 2026-04-26
   pyqt5_sip = throw "'pyqt5_sip' has been renamed to/replaced by 'pyqt5-sip'"; # Converted to throw 2025-10-29
   pyqt5_with_qtmultimedia = throw "'pyqt5_with_qtmultimedia' has been renamed to/replaced by 'pyqt5-multimedia'"; # Converted to throw 2025-10-29
-  pyqt5_with_qtwebkit = throw "'pyqt5_with_qtwebkit' has been renamed to/replaced by 'pyqt5-webkit'"; # Converted to throw 2025-10-29
+  pyqt5_with_qtwebkit = throw "'pyqt5_with_qtwebkit' has been removed as it depended on insecure&unmaintained qtwebkit"; # Added 2026-04-26
   pyqtwebengine = "'pyqtwebengine' has been removed as it depended on the removed qt5 webengine"; # Added 2026-02-10
   pyramid_beaker = throw "'pyramid_beaker' has been renamed to/replaced by 'pyramid-beaker'"; # Converted to throw 2025-10-29
   pyramid_chameleon = throw "'pyramid_chameleon' has been renamed to/replaced by 'pyramid-chameleon'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f7d546531f3f..f3c9d96815be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14746,11 +14746,6 @@ self: super: with self; {
     inherit (pkgs) mesa;
   };
 
-  # `pyqt5-webkit` should not be used by python libraries in
-  # pkgs/development/python-modules/*. Putting this attribute in
-  # `propagatedBuildInputs` may cause collisions.
-  pyqt5-webkit = self.pyqt5.override { withWebKit = true; };
-
   pyqt6 = callPackage ../development/python-modules/pyqt/6.x.nix {
     inherit (pkgs) mesa;
   };
