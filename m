From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gns3-gui: add darwin support
Date: Tue, 10 Nov 2026 16:41:01 +0000
Message-ID: <586239.patch.90a7d778f6c4@nixpkgs.nixlore.dev>
In-Reply-To: <586239@nixpkgs.nixlore.dev>
References: <586239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586239/commits/90a7d778f6c4554d4376931efd849d43214b5320
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gns3-gui/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gns3-gui/package.nix b/pkgs/by-name/gn/gns3-gui/package.nix
index 5a3ff9d80a90..224adf00f357 100644
--- a/pkgs/by-name/gn/gns3-gui/package.nix
+++ b/pkgs/by-name/gn/gns3-gui/package.nix
@@ -5,6 +5,7 @@
   lib,
   python3Packages,
   qt6,
+  stdenv,
   testers,
   writableTmpDirAsHomeHook,
 }:
@@ -23,7 +24,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   nativeBuildInputs = [ qt6.wrapQtAppsHook ];
 
-  buildInputs = [ qt6.qtwayland ];
+  buildInputs = [
+    qt6.qtbase
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    qt6.qtwayland
+  ];
 
   build-system = with python3Packages; [ setuptools ];
 
@@ -71,7 +77,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://www.gns3.com/";
     changelog = "https://github.com/GNS3/gns3-gui/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [ anthonyroussel ];
     mainProgram = "gns3";
   };
