From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] faugus-launcher: add runtimeInputs
Date: Thu, 05 Nov 2026 00:35:49 +0000
Message-ID: <583394.patch.afcbcd884427@nixpkgs.nixlore.dev>
In-Reply-To: <583394@nixpkgs.nixlore.dev>
References: <583394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583394/commits/afcbcd884427c1ac12ad42af344469f8cd070271
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faugus-launcher/package.nix | 26 ++++++++++-----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index a85e683af14d..d561fb47104a 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -75,6 +75,17 @@ python3Packages.buildPythonApplication (finalAttrs: {
       --replace-fail "/usr/lib/liblsfg-vk-layer.so" "${lib.getLib lsfg-vk}/lib/liblsfg-vk-layer.so"
   '';
 
+  runtimeInputs = [
+    coreutils
+    gawk
+    gnugrep
+    icoextract
+    pciutils
+    umu-launcher
+    xdg-utils
+  ]
+  ++ lib.optional withGameMode gamemode;
+
   dontWrapGApps = true;
 
   postFixup = ''
@@ -84,20 +95,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
         --prefix LD_PRELOAD : libgamemode.so
         --prefix LD_LIBRARY_PATH : "${lib.getLib gamemode}/lib"
       ''}
-      --suffix PATH : "${
-        lib.makeBinPath (
-          [
-            coreutils
-            gawk
-            gnugrep
-            icoextract
-            pciutils
-            umu-launcher
-            xdg-utils
-          ]
-          ++ lib.optional withGameMode gamemode
-        )
-      }"
+      --suffix PATH : ${lib.escapeShellArg (lib.makeBinPath finalAttrs.runtimeInputs)}
     )
     wrapGApp $out/bin/faugus-launcher
   '';
