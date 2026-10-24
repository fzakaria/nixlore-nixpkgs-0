From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrivegui: 1.3.2 -> 2.4.0
Date: Sat, 24 Oct 2026 18:44:30 +0000
Message-ID: <578428.patch.e8192cbd133f@nixpkgs.nixlore.dev>
In-Reply-To: <578428@nixpkgs.nixlore.dev>
References: <578428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578428/commits/e8192cbd133f37036b9b468b82d88fac9e0d72ef
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/bpozdena/OneDriveGUI/releases/tag/v2.4.0
---
 pkgs/by-name/on/onedrivegui/package.nix | 63 ++++++++++---------------
 1 file changed, 24 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/on/onedrivegui/package.nix b/pkgs/by-name/on/onedrivegui/package.nix
index a89e7a717e74..9c9305dffaa9 100644
--- a/pkgs/by-name/on/onedrivegui/package.nix
+++ b/pkgs/by-name/on/onedrivegui/package.nix
@@ -3,40 +3,23 @@
   python3Packages,
   qt6,
   fetchFromGitHub,
-  writeText,
   copyDesktopItems,
   makeDesktopItem,
-  makeWrapper,
   onedrive,
 
   nix-update-script,
 }:
 
-let
-  version = "1.3.2";
-
-  setupPy = writeText "setup.py" ''
-    from setuptools import setup
-    setup(
-      name='onedrivegui',
-      version='${version}',
-      scripts=[
-        'src/OneDriveGUI.py',
-      ],
-    )
-  '';
-
-in
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "onedrivegui";
-  inherit version;
+  version = "2.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bpozdena";
     repo = "OneDriveGUI";
-    tag = "v${version}";
-    hash = "sha256-KgpQShjSjZHNBC/aovpl/VQO5zhJZ8+8GLup75m0gJo=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lzSfWVI43JnyOvrbnFVRoeaFFe2yvWPaY7/CA8BHFp8=";
   };
 
   build-system = with python3Packages; [
@@ -46,7 +29,6 @@ python3Packages.buildPythonApplication rec {
   nativeBuildInputs = [
     copyDesktopItems
     qt6.wrapQtAppsHook
-    makeWrapper
   ];
 
   buildInputs = [
@@ -59,13 +41,22 @@ python3Packages.buildPythonApplication rec {
     requests
   ];
 
-  # wrap manually to avoid having a bash script in $out/bin with a .py extension
-  dontWrapPythonPrograms = true;
+  pythonRemoveDeps = [
+    "PySide6_Essentials"
+  ];
+
   dontWrapQtApps = true;
 
   doCheck = false; # No tests defined
   # pythonImportsCheck = [ "OneDriveGUI" ]; # requires a display
 
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ onedrive ])
+  ];
+
   desktopItems = [
     (makeDesktopItem {
       name = "OneDriveGUI";
@@ -81,25 +72,19 @@ python3Packages.buildPythonApplication rec {
 
   postPatch = ''
     # Patch global_config.py so DIR_PATH points to shared files location
-    sed -i src/global_config.py -e "s@^DIR_PATH =.*@DIR_PATH = '$out/share/OneDriveGUI'@"
-    cp ${setupPy} ${setupPy.name}
+    sed -i src/onedrive_gui/global_config.py -e "s@^DIR_PATH =.*@DIR_PATH = '$out/share/OneDriveGUI'@"
   '';
 
   postInstall = ''
     mkdir -p $out/share/OneDriveGUI
     # we do not need the `ui` directory - only resources
-    cp -r src/resources $out/share/OneDriveGUI
-    install -Dm444 -t $/out/share/icons/hicolor/48x48/apps src/resources/images/OneDriveGUI.png
-    # we put our own executable wrapper in place instead
-    rm -r $out/bin/*
-
-    makeWrapper ${python3Packages.python.interpreter} $out/bin/onedrivegui \
-      ''${qtWrapperArgs[@]} \
-      --prefix PATH : ${lib.makeBinPath [ onedrive ]} \
-      --prefix PYTHONPATH : ${
-        python3Packages.makePythonPath (dependencies ++ [ (placeholder "out") ])
-      } \
-      --add-flags $out/${python3Packages.python.sitePackages}/OneDriveGUI.py
+    cp -r $out/${python3Packages.python.sitePackages}/onedrive_gui/resources $out/share/OneDriveGUI
+    install -Dm444 -t $out/share/icons/hicolor/48x48/apps $out/share/OneDriveGUI/resources/images/OneDriveGUI.png
+  '';
+
+  postFixup = ''
+    # Rename executable
+    mv $out/bin/onedrive-gui $out/bin/onedrivegui
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -112,4 +97,4 @@ python3Packages.buildPythonApplication rec {
     maintainers = with lib.maintainers; [ philipdb ];
     platforms = lib.platforms.linux;
   };
-}
+})
