From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opentrack: 2023.3.0 -> 2024.1.1-unstable-2025-10-29
Date: Wed, 29 Oct 2025 16:30:18 +0000
Message-ID: <456771.patch.ce7ef4a6e21c@nixpkgs.nixlore.dev>
In-Reply-To: <456771@nixpkgs.nixlore.dev>
References: <456771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456771/commits/ce7ef4a6e21cd0f4e17caf72aeadaebdb9ceaa1c
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentrack/package.nix | 36 +++++++++++++--------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index 27a8cb50c47a..13e21edba534 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -8,42 +8,34 @@
   pkg-config,
   ninja,
   copyDesktopItems,
-  qt5,
+  qt6,
   opencv4,
   procps,
   eigen,
   libXdmcp,
   libevdev,
   makeDesktopItem,
-  fetchpatch,
   wineWowPackages,
   onnxruntime,
+  nix-update-script,
   withWine ? stdenv.targetPlatform.isx86_64,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "opentrack";
-  version = "2023.3.0";
+  version = "2024.1.1-unstable-2025-10-29";
 
   src = fetchFromGitHub {
     owner = "opentrack";
     repo = "opentrack";
-    tag = "opentrack-${finalAttrs.version}";
-    hash = "sha256-C0jLS55DcLJh/e5yM8kLG7fhhKvBNllv5HkfCWRIfc4=";
+    rev = "766808196cf63ddf9ceb102fba193582daceb9de";
+    hash = "sha256-xS87LFAbnRg7uBbN7ARoGts3bNYkcpOm3xhojBepgIo=";
   };
 
-  patches = [
-    # https://github.com/opentrack/opentrack/pull/1754
-    (fetchpatch {
-      url = "https://github.com/opentrack/opentrack/commit/d501d7e0b237ed0c305525788b423d842ffa356d.patch";
-      hash = "sha256-XMGHV78vt/Xn3hS+4V//pqtsdBQCfJPjIXxfwtdXX+Q=";
-    })
-  ];
-
   aruco = callPackage ./aruco.nix { };
 
   xplaneSdk = fetchzip {
-    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sdk_zip_files/XPSDK401.zip";
-    hash = "sha256-tUT9yV1949QVr5VebU/7esg7wwWkyak2TSA/kQSrbeo=";
+    url = "https://developer.x-plane.com/wp-content/plugins/code-sample-generation/sdk_zip_files/XPSDK411.zip";
+    hash = "sha256-zay5QrHJctllVFl+JhlyTDzH68h5UoxncEt+TpW3UgI=";
     # see license.txt inside the zip file
     meta.license = lib.licenses.free;
   };
@@ -55,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
     ninja
     pkg-config
-    qt5.wrapQtAppsHook
+    qt6.wrapQtAppsHook
   ]
   ++ lib.optionals withWine [ wineWowPackages.stable ];
 
@@ -67,8 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     onnxruntime
     opencv4
     procps
-    qt5.qtbase
-    qt5.qttools
+    qt6.qtbase
+    qt6.qttools
   ];
 
   cmakeFlags = [
@@ -98,6 +90,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--version-regex"
+      "^opentrack-(.+)"
+    ];
+  };
+
   meta = {
     homepage = "https://github.com/opentrack/opentrack";
     description = "Head tracking software for MS Windows, Linux, and Apple OSX";
