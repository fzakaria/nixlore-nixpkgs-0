From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] opcua-client-gui: move to by-name
Date: Sat, 27 Dec 2025 04:25:59 +0000
Message-ID: <474497.patch.769f5a084cf9@nixpkgs.nixlore.dev>
In-Reply-To: <474497@nixpkgs.nixlore.dev>
References: <474497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474497/commits/769f5a084cf9eaf992071a9633d6855f3f4c05bf
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opcua-client-gui/package.nix | 66 ++++++++++++++++++++
 pkgs/misc/opcua-client-gui/default.nix       | 66 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 66 insertions(+), 68 deletions(-)
 create mode 100644 pkgs/by-name/op/opcua-client-gui/package.nix
 delete mode 100644 pkgs/misc/opcua-client-gui/default.nix

diff --git a/pkgs/by-name/op/opcua-client-gui/package.nix b/pkgs/by-name/op/opcua-client-gui/package.nix
new file mode 100644
index 000000000000..3010ac64128b
--- /dev/null
+++ b/pkgs/by-name/op/opcua-client-gui/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  python3Packages,
+  fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+  qt5,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "opcua-client-gui";
+  version = "0.8.4";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "FreeOpcUa";
+    repo = "opcua-client-gui";
+    rev = version;
+    hash = "sha256-0BH1Txr3z4a7iFcsfnovmBUreXMvIX2zpZa8QivQVx8=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    qt5.wrapQtAppsHook
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
+
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pyqt5
+    asyncua
+    opcua-widgets
+    numpy
+    pyqtgraph
+  ];
+
+  #This test uses a deprecated libarby, when updating the package check if the test was updated as well
+  doCheck = false;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "opcua-client";
+      exec = "opcua-client";
+      comment = "OPC UA Client";
+      type = "Application";
+      #no icon because the app dosn't have one
+      desktopName = "opcua-client";
+      terminal = false;
+      categories = [ "Utility" ];
+    })
+  ];
+
+  meta = {
+    description = "OPC UA GUI Client";
+    homepage = "https://github.com/FreeOpcUa/opcua-client-gui";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+    mainProgram = "opcua-client";
+  };
+}
diff --git a/pkgs/misc/opcua-client-gui/default.nix b/pkgs/misc/opcua-client-gui/default.nix
deleted file mode 100644
index 3e94817640d9..000000000000
--- a/pkgs/misc/opcua-client-gui/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  python3Packages,
-  fetchFromGitHub,
-  makeDesktopItem,
-  copyDesktopItems,
-  desktopToDarwinBundle,
-  wrapQtAppsHook,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "opcua-client-gui";
-  version = "0.8.4";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "FreeOpcUa";
-    repo = "opcua-client-gui";
-    rev = version;
-    hash = "sha256-0BH1Txr3z4a7iFcsfnovmBUreXMvIX2zpZa8QivQVx8=";
-  };
-
-  nativeBuildInputs = [
-    copyDesktopItems
-    wrapQtAppsHook
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ desktopToDarwinBundle ];
-
-  makeWrapperArgs = [
-    "\${qtWrapperArgs[@]}"
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    pyqt5
-    asyncua
-    opcua-widgets
-    numpy
-    pyqtgraph
-  ];
-
-  #This test uses a deprecated libarby, when updating the package check if the test was updated as well
-  doCheck = false;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "opcua-client";
-      exec = "opcua-client";
-      comment = "OPC UA Client";
-      type = "Application";
-      #no icon because the app dosn't have one
-      desktopName = "opcua-client";
-      terminal = false;
-      categories = [ "Utility" ];
-    })
-  ];
-
-  meta = {
-    description = "OPC UA GUI Client";
-    homepage = "https://github.com/FreeOpcUa/opcua-client-gui";
-    platforms = lib.platforms.unix;
-    license = lib.licenses.gpl3Only;
-    maintainers = [ ];
-    mainProgram = "opcua-client";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a81eb492ecac..f4a0071e59ee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11466,8 +11466,6 @@ with pkgs;
 
   ninja_1_11 = callPackage ../by-name/ni/ninja/package.nix { ninjaRelease = "1.11"; };
 
-  opcua-client-gui = libsForQt5.callPackage ../misc/opcua-client-gui { };
-
   ostinato = libsForQt5.callPackage ../applications/networking/ostinato {
     protobuf = protobuf_21;
   };
