From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] gns3-gui: 2.2.59 -> 2.2.61
Date: Tue, 10 Nov 2026 16:40:58 +0000
Message-ID: <586239.patch.4377b216cb83@nixpkgs.nixlore.dev>
In-Reply-To: <586239@nixpkgs.nixlore.dev>
References: <586239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586239/commits/4377b216cb832578e4b3433a5b9fd6423d63f102
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/GNS3/gns3-gui/releases/tag/v2.2.60
- https://github.com/GNS3/gns3-gui/releases/tag/v2.2.61
---
 pkgs/by-name/gn/gns3-gui/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gn/gns3-gui/package.nix b/pkgs/by-name/gn/gns3-gui/package.nix
index 1122f03bc456..5a3ff9d80a90 100644
--- a/pkgs/by-name/gn/gns3-gui/package.nix
+++ b/pkgs/by-name/gn/gns3-gui/package.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  fetchpatch,
   gns3-gui,
   gns3-server,
   lib,
@@ -12,22 +11,16 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gns3-gui";
-  version = "2.2.59";
+  version = "2.2.61";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GNS3";
     repo = "gns3-gui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eYtuGVRfgUFBLxGT0xfiMhbjoMzc6F/VHjI9VN3ADAs=";
+    hash = "sha256-BgLJC5boDCpQXr//5uans/Efqihmce+HCf4+xJAlxTE=";
   };
 
-  pythonRelaxDeps = [
-    "jsonschema"
-    "psutil"
-    "sentry-sdk"
-  ];
-
   nativeBuildInputs = [ qt6.wrapQtAppsHook ];
 
   buildInputs = [ qt6.qtwayland ];
@@ -40,8 +33,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     psutil
     pyqt6
     sentry-sdk
-    setuptools
-    sip
     truststore
     qdarkstyle
   ];
@@ -78,7 +69,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       download the official GNS3 VM).
     '';
     homepage = "https://www.gns3.com/";
-    changelog = "https://github.com/GNS3/gns3-gui/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/GNS3/gns3-gui/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ anthonyroussel ];
