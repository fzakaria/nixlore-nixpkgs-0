From: "Alberto Barradas" <abcsds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] labrecorder: init at 1.17.1
Date: Tue, 03 Mar 2026 16:15:19 +0000
Message-ID: <496260.patch.87d3b7d685df@nixpkgs.nixlore.dev>
In-Reply-To: <496260@nixpkgs.nixlore.dev>
References: <496260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496260/commits/87d3b7d685df2b3e695b6cd70c96bd65593b71b1
X-GitHub-Login: abcsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lab Streaming Layer multi-stream recorder. Records data from any
combination of LSL streams (EEG, gaze, motion, etc.) into the XDF
container format, alongside optional CSV exports. Provides a Qt6 GUI
(LabRecorder) and a headless command-line variant (LabRecorderCLI).

Ships a freedesktop .desktop entry under "Science" so the app appears
in the desktop application menu.

https://github.com/labstreaminglayer/App-LabRecorder
---
 pkgs/by-name/la/labrecorder/package.nix | 70 +++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/la/labrecorder/package.nix

diff --git a/pkgs/by-name/la/labrecorder/package.nix b/pkgs/by-name/la/labrecorder/package.nix
new file mode 100644
index 000000000000..3601574d0159
--- /dev/null
+++ b/pkgs/by-name/la/labrecorder/package.nix
@@ -0,0 +1,70 @@
+{
+  cmake,
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  copyDesktopItems,
+  makeDesktopItem,
+  liblsl,
+  qt6,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "labrecorder";
+  version = "1.17.1";
+  src = fetchFromGitHub {
+    owner = "labstreaminglayer";
+    repo = "App-LabRecorder";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HXgkopaeJR6KftJHq/o+m2g8UXts3+8kI2l8mGIHJIk=";
+  };
+  nativeBuildInputs = [
+    cmake
+    copyDesktopItems
+    qt6.wrapQtAppsHook
+  ];
+  buildInputs = [
+    liblsl
+    qt6.qtbase
+  ];
+
+  postPatch = ''
+    # Include LSLCMake.cmake from liblsl so the helper functions are available
+    sed -i '1i include("${lib.getDev liblsl}/lib/cmake/lsl/LSLCMake.cmake")' CMakeLists.txt
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "labrecorder";
+      exec = "LabRecorder";
+      desktopName = "LabRecorder";
+      genericName = "Lab Streaming Layer recorder";
+      comment = "Record Lab Streaming Layer streams";
+      categories = [ "Science" ];
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 ./LabRecorder    $out/bin/LabRecorder
+    install -Dm755 ./LabRecorderCLI $out/bin/LabRecorderCLI
+
+    # Provide lowercase aliases following the usual binary naming convention
+    ln -s LabRecorder    $out/bin/labrecorder
+    ln -s LabRecorderCLI $out/bin/labrecordercli
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Record Lab Streaming Layer streams";
+    homepage = "https://github.com/labstreaminglayer/App-LabRecorder";
+    license = lib.licenses.mit;
+    mainProgram = "LabRecorder";
+    maintainers = with lib.maintainers; [ abcsds ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
