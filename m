From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.opcua-widgets,opcua-client-gui: drop
Date: Wed, 27 Aug 2025 05:05:53 +0000
Message-ID: <437393.patch.3a728dff2809@nixpkgs.nixlore.dev>
In-Reply-To: <437393@nixpkgs.nixlore.dev>
References: <437393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437393/commits/3a728dff280959c39d40bd208b8b8a8e170ea696
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed, no maintainer, and the upstream project has been inactive for years.
---
 .../python-modules/opcua-widgets/default.nix  | 40 -----------
 pkgs/misc/opcua-client-gui/default.nix        | 66 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 6 files changed, 2 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/development/python-modules/opcua-widgets/default.nix
 delete mode 100644 pkgs/misc/opcua-client-gui/default.nix

diff --git a/pkgs/development/python-modules/opcua-widgets/default.nix b/pkgs/development/python-modules/opcua-widgets/default.nix
deleted file mode 100644
index f12d7140ea62..000000000000
--- a/pkgs/development/python-modules/opcua-widgets/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  pkgs,
-  buildPythonPackage,
-  pythonOlder,
-  fetchFromGitHub,
-  pyqt5,
-  asyncua,
-}:
-
-buildPythonPackage rec {
-  pname = "opcua-widgets";
-  version = "0.6.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "FreeOpcUa";
-    repo = "opcua-widgets";
-    rev = version;
-    hash = "sha256-ABJlKYN5H/1k8ynvSTSoJBX12vTTyavuNUAmTJ84mn0=";
-  };
-
-  disabled = pythonOlder "3.10";
-
-  propagatedBuildInputs = [
-    pyqt5
-    asyncua
-  ];
-
-  pythonImportsCheck = [ "uawidgets" ];
-
-  #This test is broken, when updating this package check if the test was fixed.
-  doCheck = false;
-
-  meta = with pkgs.lib; {
-    description = "Common widgets for opcua-modeler og opcua-client-gui";
-    homepage = "https://github.com/FreeOpcUa/opcua-widgets";
-    license = licenses.gpl3Only;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/misc/opcua-client-gui/default.nix b/pkgs/misc/opcua-client-gui/default.nix
deleted file mode 100644
index 26ef34fd7715..000000000000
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
-  meta = with lib; {
-    description = "OPC UA GUI Client";
-    homepage = "https://github.com/FreeOpcUa/opcua-client-gui";
-    platforms = platforms.unix;
-    license = licenses.gpl3Only;
-    maintainers = [ ];
-    mainProgram = "opcua-client";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 58e7cf890438..3a5e4a262ccf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1735,6 +1735,7 @@ mapAliases {
   onevpl-intel-gpu = lib.warnOnInstantiate "onevpl-intel-gpu has been renamed to vpl-gpu-rt" vpl-gpu-rt; # Added 2024-06-04
   openai-triton-llvm = triton-llvm; # added 2024-07-18
   openai-whisper-cpp = whisper-cpp; # Added 2024-12-13
+  opcua-client-gui = throw "opcua-client-gui has been removed as it is unmaintained"; # added 2025-08-27
   opencv2 = throw "opencv2 has been removed as it is obsolete and was not used by any other package; please migrate to OpenCV 4"; # Added 2024-08-20
   opencv3 = throw "opencv3 has been removed as it is obsolete and was not used by any other package; please migrate to OpenCV 4"; # Added 2024-08-20
   openafs_1_8 = openafs; # Added 2022-08-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4065cb327e2..13889d126f05 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12571,8 +12571,6 @@ with pkgs;
 
   nootka = qt5.callPackage ../applications/audio/nootka { };
 
-  opcua-client-gui = libsForQt5.callPackage ../misc/opcua-client-gui { };
-
   ostinato = libsForQt5.callPackage ../applications/networking/ostinato {
     protobuf = protobuf_21;
   };
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fdb38432f1dd..e33ba84d98d1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -481,6 +481,7 @@ mapAliases ({
   ntlm-auth = throw "ntlm-auth has been removed, because it relies on the md4 implementation provided by openssl. Use pyspnego instead.";
   oauth = throw "oauth has been removed as it is unmaintained"; # added 2025-05-16
   oauth2 = throw "oauth2 has been removed as it is unmaintained"; # added 2025-05-16
+  opcua-widgets = throw "opcua-widgets has been removed as it is unmaintained"; # added 2025-08-27
   openai-triton = triton; # added 2024-07-18
   openai-triton-bin = triton-bin; # added 2024-07-18
   openai-triton-cuda = triton-cuda; # added 2024-07-18
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 63a2b6385f5d..05cfbf01c67d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10775,8 +10775,6 @@ self: super: with self; {
 
   oocsi = callPackage ../development/python-modules/oocsi { };
 
-  opcua-widgets = callPackage ../development/python-modules/opcua-widgets { };
-
   open-clip-torch = callPackage ../development/python-modules/open-clip-torch { };
 
   open-garage = callPackage ../development/python-modules/open-garage { };
